From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: a few postgresql questions (on authentication mostly)
Date: Sun, 09 Jul 2023 14:45:57 +0000
Message-ID: <242486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242486
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am a postgresql noob and have some difficulties setting up authentification as I want (seems like "postgres" user authentification is set to "peer" but that user has no password ?). 
Some things I noticed:
```
ls -l /var/lib/postgresql/14
total 100
drwx------ 5 postgres postgres 4096 05-10 23:48 base
drwx------ 2 postgres postgres 4096 07-09 13:49 global
drwx------ 2 postgres postgres 4096 05-10 23:48 pg_commit_ts
drwx------ 2 postgres postgres 4096 05-10 23:48 pg_dynshmem
-rw------- 1 postgres postgres 4787 07-09 00:49 pg_hba.conf
-rw------- 1 postgres postgres 1636 05-10 23:48 pg_ident.conf
```
there is a pg_hba.conf there but it looks completely ignored by the postgresql module, that instead looks at 
`hba_file = "${pkgs.writeText "pg_hba.conf" cfg.authentication}";`. Shouldn't we remove that file then ?

Also the config file is in a subdirectory:
```
   # The main PostgreSQL configuration file.
  configFile = pkgs.writeTextDir "postgresql.conf" (concatStringsSep "\n" (mapAttrsToList (n: v: "${n} = ${toStr v}") cfg.settings));
 ```
 can't we use writeTextFile instead (less nesting) ? the file could be generated via `lib.generators.toKeyValue` instead too !

cc @thoughtpolice @danbst 


## Technical details
master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242486
