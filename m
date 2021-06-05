From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 05 Jun 2021 22:25:03 +0000
Message-ID: <113244.c855303926@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-855303926
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried this module again, but got a bunch of SQL errors while starting and accesing `builds.sr.ht.local`:
```
Jun 06 01:15:15 localhost postgres[902505]: [902505] ERROR:  duplicate key value violates unique constraint "pg_type_typname_nsp_index"
Jun 06 01:15:15 localhost postgres[902505]: [902505] DETAIL:  Key (typname, typnamespace)=(user_notes_id_seq, 2200) already exists.
Jun 06 01:15:15 localhost postgres[902505]: [902505] STATEMENT:
Jun 06 01:15:15 localhost postgres[902505]:         CREATE TABLE user_notes (
Jun 06 01:15:15 localhost postgres[902505]:                 id SERIAL NOT NULL,
Jun 06 01:15:15 localhost postgres[902505]:                 created TIMESTAMP WITHOUT TIME ZONE NOT NULL,
Jun 06 01:15:15 localhost postgres[902505]:                 user_id INTEGER NOT NULL,
Jun 06 01:15:15 localhost postgres[902505]:                 note VARCHAR,
Jun 06 01:15:15 localhost postgres[902505]:                 PRIMARY KEY (id),
Jun 06 01:15:15 localhost postgres[902505]:                 FOREIGN KEY(user_id) REFERENCES "user" (id)
Jun 06 01:15:15 localhost postgres[902505]:         )
Jun 06 01:15:15 localhost postgres[902505]:
Jun 06 01:15:15 localhost postgres[902505]:
Jun 06 01:15:15 localhost metasrht-pre-start[902485]: Discovering APIs...
Jun 06 01:15:15 localhost metasrht-pre-start[902485]: Traceback (most recent call last):
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1276, in _execute_context
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     self.dialect.do_execute(
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/default.py", line 608, in do_execute
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     cursor.execute(statement, parameters)
Jun 06 01:15:15 localhost metasrht-pre-start[902485]: psycopg2.errors.UniqueViolation: duplicate key value violates unique constraint "pg_type_typname_nsp_index"
Jun 06 01:15:15 localhost metasrht-pre-start[902485]: DETAIL:  Key (typname, typnamespace)=(user_notes_id_seq, 2200) already exists.
Jun 06 01:15:15 localhost metasrht-pre-start[902485]: The above exception was the direct cause of the following exception:
Jun 06 01:15:15 localhost metasrht-pre-start[902485]: Traceback (most recent call last):
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/2xw1rgf3hak23q53d248jh04wl6d7bcn-metasrht-gen-db", line 3, in <module>
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     db.create()
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/srht/database.py", line 69, in create
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     Base.metadata.create_all(bind=self.engine)
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/schema.py", line 4663, in create_all
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     bind._run_visitor(
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 2095, in _run_visitor
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     conn._run_visitor(visitorcallable, element, **kwargs)
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1656, in _run_visitor
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     visitorcallable(self.dialect, self, **kwargs).traverse_single(element)
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/visitors.py", line 145, in traverse_single
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     return meth(obj, **kw)
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/ddl.py", line 783, in visit_metadata
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     self.traverse_single(
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/visitors.py", line 145, in traverse_single
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     return meth(obj, **kw)
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/ddl.py", line 827, in visit_table
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     self.connection.execute(
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1011, in execute
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     return meth(self, multiparams, params)
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/ddl.py", line 72, in _execute_on_connection
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     return connection._execute_ddl(self, multiparams, params)
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1068, in _execute_ddl
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     ret = self._execute_context(
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1316, in _execute_context
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     self._handle_dbapi_exception(
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1510, in _handle_dbapi_exception
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     util.raise_(
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/util/compat.py", line 182, in raise_
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     raise exception
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1276, in _execute_context
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     self.dialect.do_execute(
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/default.py", line 608, in do_execute
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:     cursor.execute(statement, parameters)
Jun 06 01:15:15 localhost metasrht-pre-start[902485]: sqlalchemy.exc.IntegrityError: (psycopg2.errors.UniqueViolation) duplicate key value violates unique constraint "pg_type_typname_nsp_index"
Jun 06 01:15:15 localhost metasrht-pre-start[902485]: DETAIL:  Key (typname, typnamespace)=(user_notes_id_seq, 2200) already exists.
Jun 06 01:15:15 localhost metasrht-pre-start[902485]: [SQL:
Jun 06 01:15:15 localhost metasrht-pre-start[902485]: CREATE TABLE user_notes (
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:         id SERIAL NOT NULL,
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:         created TIMESTAMP WITHOUT TIME ZONE NOT NULL,
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:         user_id INTEGER NOT NULL,
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:         note VARCHAR,
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:         PRIMARY KEY (id),
Jun 06 01:15:15 localhost metasrht-pre-start[902485]:         FOREIGN KEY(user_id) REFERENCES "user" (id)
Jun 06 01:15:15 localhost metasrht-pre-start[902485]: )
Jun 06 01:15:15 localhost metasrht-pre-start[902485]: ]
Jun 06 01:15:15 localhost metasrht-pre-start[902485]: (Background on this error at: http://sqlalche.me/e/13/gkpj)

Jun 06 01:15:15 localhost postgres[902507]: [902507] ERROR:  relation "pgpkey" already exists
Jun 06 01:15:15 localhost postgres[902507]: [902507] STATEMENT:
Jun 06 01:15:15 localhost postgres[902507]:         CREATE TABLE pgpkey (
Jun 06 01:15:15 localhost postgres[902507]:                 id SERIAL NOT NULL,
Jun 06 01:15:15 localhost postgres[902507]:                 created TIMESTAMP WITHOUT TIME ZONE,
Jun 06 01:15:15 localhost postgres[902507]:                 user_id INTEGER,
Jun 06 01:15:15 localhost postgres[902507]:                 key VARCHAR(32768),
Jun 06 01:15:15 localhost postgres[902507]:                 key_id VARCHAR(512),
Jun 06 01:15:15 localhost postgres[902507]:                 email VARCHAR(256),
Jun 06 01:15:15 localhost postgres[902507]:                 PRIMARY KEY (id),
Jun 06 01:15:15 localhost postgres[902507]:                 FOREIGN KEY(user_id) REFERENCES "user" (id)
Jun 06 01:15:15 localhost postgres[902507]:         )
Jun 06 01:15:15 localhost postgres[902507]:
Jun 06 01:15:15 localhost postgres[902507]:
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]: Discovering APIs...
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]: Traceback (most recent call last):
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1276, in _execute_context
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     self.dialect.do_execute(
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/default.py", line 608, in do_execute
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     cursor.execute(statement, parameters)
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]: psycopg2.errors.DuplicateTable: relation "pgpkey" already exists
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]: The above exception was the direct cause of the following exception:
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]: Traceback (most recent call last):
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/2xw1rgf3hak23q53d248jh04wl6d7bcn-metasrht-gen-db", line 3, in <module>
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     db.create()
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/srht/database.py", line 69, in create
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     Base.metadata.create_all(bind=self.engine)
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/schema.py", line 4663, in create_all
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     bind._run_visitor(
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 2095, in _run_visitor
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     conn._run_visitor(visitorcallable, element, **kwargs)
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1656, in _run_visitor
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     visitorcallable(self.dialect, self, **kwargs).traverse_single(element)
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/visitors.py", line 145, in traverse_single
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     return meth(obj, **kw)
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/ddl.py", line 783, in visit_metadata
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     self.traverse_single(
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/visitors.py", line 145, in traverse_single
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     return meth(obj, **kw)
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/ddl.py", line 827, in visit_table
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     self.connection.execute(
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1011, in execute
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     return meth(self, multiparams, params)
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/ddl.py", line 72, in _execute_on_connection
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     return connection._execute_ddl(self, multiparams, params)
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1068, in _execute_ddl
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     ret = self._execute_context(
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1316, in _execute_context
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     self._handle_dbapi_exception(
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1510, in _handle_dbapi_exception
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     util.raise_(
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/util/compat.py", line 182, in raise_
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     raise exception
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1276, in _execute_context
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     self.dialect.do_execute(
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/default.py", line 608, in do_execute
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:     cursor.execute(statement, parameters)
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]: sqlalchemy.exc.ProgrammingError: (psycopg2.errors.DuplicateTable) relation "pgpkey" already exists
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]: [SQL:
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]: CREATE TABLE pgpkey (
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:         id SERIAL NOT NULL,
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:         created TIMESTAMP WITHOUT TIME ZONE,
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:         user_id INTEGER,
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:         key VARCHAR(32768),
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:         key_id VARCHAR(512),
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:         email VARCHAR(256),
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:         PRIMARY KEY (id),
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]:         FOREIGN KEY(user_id) REFERENCES "user" (id)
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]: )
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]: ]
Jun 06 01:15:15 localhost metasrht-api-pre-start[902484]: (Background on this error at: http://sqlalche.me/e/13/f405)

Jun 06 01:15:18 localhost hubsrht-pre-start[902504]: INFO  [alembic.runtime.migration] Running stamp_revision  -> 5b1ac5bdb471
Jun 06 01:15:18 localhost postgres[902545]: [902545] ERROR:  duplicate key value violates unique constraint "pg_type_typname_nsp_index"
Jun 06 01:15:18 localhost postgres[902545]: [902545] DETAIL:  Key (typname, typnamespace)=(oauthclient_id_seq, 2200) already exists.
Jun 06 01:15:18 localhost postgres[902545]: [902545] STATEMENT:
Jun 06 01:15:18 localhost postgres[902545]:         CREATE TABLE oauthclient (
Jun 06 01:15:18 localhost postgres[902545]:                 id SERIAL NOT NULL,
Jun 06 01:15:18 localhost postgres[902545]:                 created TIMESTAMP WITHOUT TIME ZONE NOT NULL,
Jun 06 01:15:18 localhost postgres[902545]:                 updated TIMESTAMP WITHOUT TIME ZONE NOT NULL,
Jun 06 01:15:18 localhost postgres[902545]:                 client_name VARCHAR(256) NOT NULL,
Jun 06 01:15:18 localhost postgres[902545]:                 client_id VARCHAR(16) NOT NULL,
Jun 06 01:15:18 localhost postgres[902545]:                 client_secret_hash VARCHAR(128) NOT NULL,
Jun 06 01:15:18 localhost postgres[902545]:                 client_secret_partial VARCHAR(8) NOT NULL,
Jun 06 01:15:18 localhost postgres[902545]:                 redirect_uri VARCHAR(256),
Jun 06 01:15:18 localhost postgres[902545]:                 preauthorized BOOLEAN NOT NULL,
Jun 06 01:15:18 localhost postgres[902545]:                 user_id INTEGER,
Jun 06 01:15:18 localhost postgres[902545]:                 PRIMARY KEY (id),
Jun 06 01:15:18 localhost postgres[902545]:                 FOREIGN KEY(user_id) REFERENCES "user" (id)
Jun 06 01:15:18 localhost postgres[902545]:         )
Jun 06 01:15:18 localhost postgres[902545]:
Jun 06 01:15:18 localhost postgres[902545]:
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]: Discovering APIs...
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]: Traceback (most recent call last):
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1276, in _execute_context
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     self.dialect.do_execute(
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/default.py", line 608, in do_execute
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     cursor.execute(statement, parameters)
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]: psycopg2.errors.UniqueViolation: duplicate key value violates unique constraint "pg_type_typname_nsp_index"
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]: DETAIL:  Key (typname, typnamespace)=(oauthclient_id_seq, 2200) already exists.
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]: The above exception was the direct cause of the following exception:
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]: Traceback (most recent call last):
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/2xw1rgf3hak23q53d248jh04wl6d7bcn-metasrht-gen-db", line 3, in <module>
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     db.create()
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/srht/database.py", line 69, in create
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     Base.metadata.create_all(bind=self.engine)
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/schema.py", line 4663, in create_all
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     bind._run_visitor(
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 2095, in _run_visitor
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     conn._run_visitor(visitorcallable, element, **kwargs)
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1656, in _run_visitor
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     visitorcallable(self.dialect, self, **kwargs).traverse_single(element)
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/visitors.py", line 145, in traverse_single
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     return meth(obj, **kw)
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/ddl.py", line 783, in visit_metadata
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     self.traverse_single(
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/visitors.py", line 145, in traverse_single
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     return meth(obj, **kw)
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/ddl.py", line 827, in visit_table
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     self.connection.execute(
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1011, in execute
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     return meth(self, multiparams, params)
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/ddl.py", line 72, in _execute_on_connection
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     return connection._execute_ddl(self, multiparams, params)
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1068, in _execute_ddl
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     ret = self._execute_context(
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1316, in _execute_context
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     self._handle_dbapi_exception(
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1510, in _handle_dbapi_exception
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     util.raise_(
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/util/compat.py", line 182, in raise_
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     raise exception
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1276, in _execute_context
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     self.dialect.do_execute(
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/default.py", line 608, in do_execute
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:     cursor.execute(statement, parameters)
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]: sqlalchemy.exc.IntegrityError: (psycopg2.errors.UniqueViolation) duplicate key value violates unique constraint "pg_type_typname_nsp_index"
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]: DETAIL:  Key (typname, typnamespace)=(oauthclient_id_seq, 2200) already exists.
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]: [SQL:
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]: CREATE TABLE oauthclient (
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:         id SERIAL NOT NULL,
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:         created TIMESTAMP WITHOUT TIME ZONE NOT NULL,
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:         updated TIMESTAMP WITHOUT TIME ZONE NOT NULL,
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:         client_name VARCHAR(256) NOT NULL,
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:         client_id VARCHAR(16) NOT NULL,
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:         client_secret_hash VARCHAR(128) NOT NULL,
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:         client_secret_partial VARCHAR(8) NOT NULL,
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:         redirect_uri VARCHAR(256),
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:         preauthorized BOOLEAN NOT NULL,
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:         user_id INTEGER,
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:         PRIMARY KEY (id),
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]:         FOREIGN KEY(user_id) REFERENCES "user" (id)
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]: )
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]: ]
Jun 06 01:15:18 localhost metasrht-api-pre-start[902522]: (Background on this error at: http://sqlalche.me/e/13/gkpj)
Jun 06 01:15:18 localhost metasrht-pre-start[902523]: Discovering APIs...

Jun 06 01:17:00 localhost postgres[902711]: [902711] ERROR:  relation "user" does not exist at character 543
Jun 06 01:17:00 localhost postgres[902711]: [902711] STATEMENT:  SELECT "user".id AS user_id, "user".created AS user_created, "user".updated AS user_updated, "user".username AS user_username, "user".email AS user_email, "user".user_type AS user_user_type, "user".url AS user_url, "user".location AS user_location, "user".bio AS user_bio, "user".suspension_notice AS user_suspension_notice, "user".oauth_token AS user_oauth_token, "user".oauth_token_expires AS user_oauth_token_expires, "user".oauth_token_scopes AS user_oauth_token_scopes, "user".oauth_revocation_token AS user_oauth_revocation_token
Jun 06 01:17:00 localhost postgres[902711]:         FROM "user"
Jun 06 01:17:00 localhost postgres[902711]:         WHERE "user".username = 'misuzu'
Jun 06 01:17:00 localhost gunicorn[902499]: [2021-06-06 01:17:00,641] ERROR in app: Exception on / [GET]
Jun 06 01:17:00 localhost gunicorn[902499]: Traceback (most recent call last):
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1276, in _execute_context
Jun 06 01:17:00 localhost gunicorn[902499]:     self.dialect.do_execute(
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/default.py", line 608, in do_execute
Jun 06 01:17:00 localhost gunicorn[902499]:     cursor.execute(statement, parameters)
Jun 06 01:17:00 localhost gunicorn[902499]: psycopg2.errors.UndefinedTable: relation "user" does not exist
Jun 06 01:17:00 localhost gunicorn[902499]: LINE 2: FROM "user"
Jun 06 01:17:00 localhost gunicorn[902499]:              ^
Jun 06 01:17:00 localhost gunicorn[902499]: The above exception was the direct cause of the following exception:
Jun 06 01:17:00 localhost gunicorn[902499]: Traceback (most recent call last):
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/flask/app.py", line 2447, in wsgi_app
Jun 06 01:17:00 localhost gunicorn[902499]:     response = self.full_dispatch_request()
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/flask/app.py", line 1952, in full_dispatch_request
Jun 06 01:17:00 localhost gunicorn[902499]:     rv = self.handle_user_exception(e)
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/flask/app.py", line 1821, in handle_user_exception
Jun 06 01:17:00 localhost gunicorn[902499]:     reraise(exc_type, exc_value, tb)
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/flask/_compat.py", line 39, in reraise
Jun 06 01:17:00 localhost gunicorn[902499]:     raise value
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/flask/app.py", line 1948, in full_dispatch_request
Jun 06 01:17:00 localhost gunicorn[902499]:     rv = self.preprocess_request()
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/flask/app.py", line 2242, in preprocess_request
Jun 06 01:17:00 localhost gunicorn[902499]:     rv = func()
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/srht/flask.py", line 388, in get_session_cookie
Jun 06 01:17:00 localhost gunicorn[902499]:     g.current_user = self.oauth_service.lookup_user(user_info["name"])
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/srht/oauth/interface.py", line 194, in lookup_user
Jun 06 01:17:00 localhost gunicorn[902499]:     user = User.query.filter(User.username == username).one_or_none()
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/orm/query.py", line 3459, in one_or_none
Jun 06 01:17:00 localhost gunicorn[902499]:     ret = list(self)
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/orm/query.py", line 3535, in __iter__
Jun 06 01:17:00 localhost gunicorn[902499]:     return self._execute_and_instances(context)
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/orm/query.py", line 3560, in _execute_and_instances
Jun 06 01:17:00 localhost gunicorn[902499]:     result = conn.execute(querycontext.statement, self._params)
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1011, in execute
Jun 06 01:17:00 localhost gunicorn[902499]:     return meth(self, multiparams, params)
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/sql/elements.py", line 298, in _execute_on_connection
Jun 06 01:17:00 localhost gunicorn[902499]:     return connection._execute_clauseelement(self, multiparams, params)
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1124, in _execute_clauseelement
Jun 06 01:17:00 localhost gunicorn[902499]:     ret = self._execute_context(
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1316, in _execute_context
Jun 06 01:17:00 localhost gunicorn[902499]:     self._handle_dbapi_exception(
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1510, in _handle_dbapi_exception
Jun 06 01:17:00 localhost gunicorn[902499]:     util.raise_(
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/util/compat.py", line 182, in raise_
Jun 06 01:17:00 localhost gunicorn[902499]:     raise exception
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/base.py", line 1276, in _execute_context
Jun 06 01:17:00 localhost gunicorn[902499]:     self.dialect.do_execute(
Jun 06 01:17:00 localhost gunicorn[902499]:   File "/nix/store/a8xq7rnhv9k4rj8s5wd94nmpx46im39d-python3-3.8.9-env/lib/python3.8/site-packages/sqlalchemy/engine/default.py", line 608, in do_execute
Jun 06 01:17:00 localhost gunicorn[902499]:     cursor.execute(statement, parameters)
Jun 06 01:17:00 localhost gunicorn[902499]: sqlalchemy.exc.ProgrammingError: (psycopg2.errors.UndefinedTable) relation "user" does not exist
Jun 06 01:17:00 localhost gunicorn[902499]: LINE 2: FROM "user"
Jun 06 01:17:00 localhost gunicorn[902499]:              ^
Jun 06 01:17:00 localhost gunicorn[902499]: [SQL: SELECT "user".id AS user_id, "user".created AS user_created, "user".updated AS user_updated, "user".username AS user_username, "user".email AS user_email, "user".user_type AS user_user_type, "user".url AS user_url, "user".location AS user_location, "user".bio AS user_bio, "user".suspension_notice AS user_suspension_notice, "user".oauth_token AS user_oauth_token, "user".oauth_token_expires AS user_oauth_token_expires, "user".oauth_token_scopes AS user_oauth_token_scopes, "user".oauth_revocation_token AS user_oauth_revocation_token
Jun 06 01:17:00 localhost gunicorn[902499]: FROM "user"
Jun 06 01:17:00 localhost gunicorn[902499]: WHERE "user".username = %(username_1)s]
Jun 06 01:17:00 localhost gunicorn[902499]: [parameters: {'username_1': 'misuzu'}]
Jun 06 01:17:00 localhost gunicorn[902499]: (Background on this error at: http://sqlalche.me/e/13/f405)
```
```nix
{ config, pkgs, ... }:

{
  networking.hosts = {
    "127.0.0.1" = [
      "builds.sr.ht.local"
      "git.sr.ht.local"
      "hub.sr.ht.local"
      "logs.sr.ht.local"
      "man.sr.ht.local"
      "meta.sr.ht.local"
      "sr.ht.local"
    ];
  };

  services.sourcehut = {
    enable = true;
    originBase = "sr.ht.local";
    services = [
      "builds"
      "git"
      "hub"
      "man"
      "meta"
    ];
    builds = {
      enableWorker = true;
    };
    settings = {
      "sr.ht" = {
        environment = "production";
        global-domain = "sr.ht.local";
        origin = "http://sr.ht.local";
        # nix shell nixpkgs#sourcehut.coresrht -c srht-keygen network
        network-key = "OeXzQ6A8Vcgt5QJkXScuxeXCtfdKzKev99BRNb3_CWQ=";
        # nix shell nixpkgs#sourcehut.coresrht -c srht-keygen service
        service-key = "62427596fed00fa48c19f95bc85c14d0c618a5f8c130b53ba9a6a6b403bf1507";
      };
      # nix shell nixpkgs#sourcehut.metasrht -c metasrht-manageuser -t admin -e mymail@gmail.com misuzu
      "meta.sr.ht" = {
        origin = "http://meta.sr.ht.local";
      };
      "meta.sr.ht::settings" = {
        onboarding-redirect = "http://meta.sr.ht.local";
      };
      # nix shell nixpkgs#sourcehut.coresrht -c srht-keygen webhook
      webhooks.private-key= "U7yd/8mGs/v0O3kId4jpeSghUCa9tqP1fYQwSV8UOqo=";
    };
  };

  services.nginx = {
    enable = true;
    # only recommendedProxySettings are strictly required, but the rest make sense as well.
    recommendedTlsSettings = true;
    recommendedOptimisation = true;
    recommendedGzipSettings = true;
    recommendedProxySettings = true;

    virtualHosts = with pkgs.lib; {
      "builds.sr.ht.local".forceSSL = mkForce false;
      "git.sr.ht.local".forceSSL = mkForce false;
      "hub.sr.ht.local".forceSSL = mkForce false;
      "logs.sr.ht.local".forceSSL = mkForce false;
      "man.sr.ht.local".forceSSL = mkForce false;
      "meta.sr.ht.local".forceSSL = mkForce false;
      "sr.ht.local".forceSSL = mkForce false;
    };
  };
}
```
