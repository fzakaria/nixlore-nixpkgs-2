From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-postgresql-netfields: run tests & update
Date: Mon, 25 Sep 2023 20:52:14 +0000
Message-ID: <257312.c1734446183@nixpkgs.nixlore.dev>
In-Reply-To: <257312@nixpkgs.nixlore.dev>
References: <257312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257312#issuecomment-1734446183
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, best to leave it off on darwin. I can reproduce the error in x86_64-darwin as well. Remember to accept `stdenv` in the function arguments, currently `stdenv.isDarwin` does not resolve.

```
django-postgresql-netfields-x86_64-darwin> Executing pytestCheckPhase
django-postgresql-netfields-x86_64-darwin> initializing postgresql
django-postgresql-netfields-x86_64-darwin> The files belonging to this database system will be owned by user "_nixbld1".
django-postgresql-netfields-x86_64-darwin> This user must also own the server process.
django-postgresql-netfields-x86_64-darwin> 
django-postgresql-netfields-x86_64-darwin> The database cluster will be initialized with locale "en_US.UTF-8".
django-postgresql-netfields-x86_64-darwin> The default database encoding has accordingly been set to "UTF8".
django-postgresql-netfields-x86_64-darwin> The default text search configuration will be set to "english".
django-postgresql-netfields-x86_64-darwin> 
django-postgresql-netfields-x86_64-darwin> Data page checksums are disabled.
django-postgresql-netfields-x86_64-darwin> 
django-postgresql-netfields-x86_64-darwin> creating directory /private/tmp/nix-build-python3.10-django-postgresql-netfields-1.3.1.drv-0/postgresql ... ok
django-postgresql-netfields-x86_64-darwin> creating subdirectories ... ok
django-postgresql-netfields-x86_64-darwin> selecting dynamic shared memory implementation ... posix
django-postgresql-netfields-x86_64-darwin> selecting default max_connections ... 20
django-postgresql-netfields-x86_64-darwin> selecting default shared_buffers ... 400kB
django-postgresql-netfields-x86_64-darwin> selecting default time zone ... UTC
django-postgresql-netfields-x86_64-darwin> creating configuration files ... ok
django-postgresql-netfields-x86_64-darwin> running bootstrap script ... 2023-09-25 20:51:21.592 UTC [87935] FATAL:  could not create shared memory segment: Operation not permitted
django-postgresql-netfields-x86_64-darwin> 2023-09-25 20:51:21.592 UTC [87935] DETAIL:  Failed system call was shmget(key=371781163, size=56, 03600).
django-postgresql-netfields-x86_64-darwin> child process exited with exit code 1
django-postgresql-netfields-x86_64-darwin> initdb: removing data directory "/private/tmp/nix-build-python3.10-django-postgresql-netfields-1.3.1.drv-0/postgresql"
