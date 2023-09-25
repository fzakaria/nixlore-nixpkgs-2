From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-postgresql-netfields: run tests & update
Date: Mon, 25 Sep 2023 20:15:24 +0000
Message-ID: <257312.rc1336345807@nixpkgs.nixlore.dev>
In-Reply-To: <257312.patch.a14188437829@nixpkgs.nixlore.dev>
References: <257312@nixpkgs.nixlore.dev> <257312.patch.a14188437829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257312#discussion_r1336345807
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-postgresql-netfields/default.nix b/pkgs/development/python-modules/django-postgresql-netfields/default.nix
> @@ -30,23 +34,17 @@ buildPythonPackage rec {
>      six
>    ];
>  
> -  # tests need a postgres database
> -  doCheck = false;

The tests can only run on Linux if they need postgresql.

```

django-postgresql-netfields-aarch64-darwin> Executing pytestCheckPhase
django-postgresql-netfields-aarch64-darwin> initializing postgresql
django-postgresql-netfields-aarch64-darwin> The files belonging to this database system will be owned by user "_nixbld1".
django-postgresql-netfields-aarch64-darwin> This user must also own the server process.
django-postgresql-netfields-aarch64-darwin> 
django-postgresql-netfields-aarch64-darwin> The database cluster will be initialized with locale "en_US.UTF-8".
django-postgresql-netfields-aarch64-darwin> The default database encoding has accordingly been set to "UTF8".
django-postgresql-netfields-aarch64-darwin> The default text search configuration will be set to "english".
django-postgresql-netfields-aarch64-darwin> 
django-postgresql-netfields-aarch64-darwin> Data page checksums are disabled.
django-postgresql-netfields-aarch64-darwin> 
django-postgresql-netfields-aarch64-darwin> creating directory /private/tmp/nix-build-python3.10-django-postgresql-netfields-1.3.1.drv-0/postgresql ... ok
django-postgresql-netfields-aarch64-darwin> creating subdirectories ... ok
django-postgresql-netfields-aarch64-darwin> selecting dynamic shared memory implementation ... posix
django-postgresql-netfields-aarch64-darwin> selecting default max_connections ... 20
django-postgresql-netfields-aarch64-darwin> selecting default shared_buffers ... 400kB
django-postgresql-netfields-aarch64-darwin> selecting default time zone ... UTC
django-postgresql-netfields-aarch64-darwin> creating configuration files ... ok
django-postgresql-netfields-aarch64-darwin> running bootstrap script ... 2023-09-25 20:14:20.055 UTC [87086] FATAL:  could not create shared memory segment: Operation not permitted
django-postgresql-netfields-aarch64-darwin> 2023-09-25 20:14:20.055 UTC [87086] DETAIL:  Failed system call was shmget(key=371780822, size=56, 03600).
django-postgresql-netfields-aarch64-darwin> child process exited with exit code 1
django-postgresql-netfields-aarch64-darwin> initdb: removing data directory "/private/tmp/nix-build-python3.10-django-postgresql-netfields-1.3.1.drv-0/postgresql"
