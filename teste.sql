CREATE DATABASE escola;
USE escola;

CREATE TABLE tbl_alunos (
id_aluno INT AUTO_INCREMENT PRIMARY KEY,
nome_aluno VARCHAR (100),
idade_aluno INT,
nota_aluno DECIMAL (10,2),
aluno_ativo BOOL
);

CREATE TABLE tbl_cursos (
id_curso INT AUTO_INCREMENT PRIMARY KEY,
nome_curso VARCHAR (100),
carga_horaria INT
);

CREATE TABLE tbl_matriculas (
id_matricula INT AUTO_INCREMENT PRIMARY KEY,
fk_id_aluno INT,
fk_id_curso INT
);


ALTER TABLE tbl_matriculas ADD CONSTRAINT FOREIGN KEY (fk_id_aluno)
REFERENCES tbl_alunos (id_aluno);


ALTER TABLE tbl_matriculas ADD CONSTRAINT FOREIGN KEY (fk_id_curso)
REFERENCES tbl_cursos (id_curso);


INSERT INTO tbl_alunos (nome_aluno, idade_aluno, nota_aluno, aluno_ativo) VALUES
('luis', '20', '8.5', '0'),
('ana', '22', '9.0', '0'),
('fernando', '19', '7.2', '1'),
('maria', '21', '9.5', '0'),
('carlos', '23', '6.8', '1');

# inserir dados na tabela

INSERT INTO tbl_cursos (nome_curso, carga_horaria) VALUES
('fisica', '80'),
('sql', '40'),
('python', '60'),
('java', '70'),
('front end','50');


INSERT INTO tbl_matriculas (fk_id_aluno, fk_id_curso) VALUES
('1', '1'),
('2', '2'),
('3', '3'),
('5', '5');

# alterando a tabela, add uma nova coluno.

ALTER TABLE tbl_alunos ADD email_aluno VARCHAR (100);

# altera a tabela, modifica uma coluna existente.

ALTER TABLE tbl_alunos MODIFY COLUMN nome_aluno VARCHAR(200);

# altera a tabela, modifica uma coluna existente.

ALTER TABLE tbl_alunos MODIFY COLUMN nome_aluno VARCHAR(100) NOT NULL;

# alterando a tabela, add uma nova coluno.

ALTER TABLE tbl_alunos ADD telefone_aluno VARCHAR(100);

# altera a tabela, apaga uma coluna.

ALTER TABLE tbl_alunos DROP COLUMN telefone_aluno;

#alterar o nome de um valor na tabela

UPDATE tbl_alunos
SET nome_aluno = 'luiz henrique'
WHERE id_aluno = '1';

# alterando a nota do id 5

UPDATE tbl_alunos
SET nota_aluno = '8.0'
WHERE id_aluno = '5';

