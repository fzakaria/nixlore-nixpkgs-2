From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Wed, 18 Oct 2023 14:54:40 +0000
Message-ID: <227869.c1768643121@nixpkgs.nixlore.dev>
In-Reply-To: <227869@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#issuecomment-1768643121
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on aarch64-darwin

Error log
```
flask-dramatiq> pytestCheckPhase
flask-dramatiq> Executing pytestCheckPhase
flask-dramatiq> initializing postgresql
flask-dramatiq> The files belonging to this database system will be owned by user "_nixbld1".
flask-dramatiq> This user must also own the server process.
flask-dramatiq> 
flask-dramatiq> The database cluster will be initialized with locale "en_US.UTF-8".
flask-dramatiq> The default database encoding has accordingly been set to "UTF8".
flask-dramatiq> The default text search configuration will be set to "english".
flask-dramatiq> 
flask-dramatiq> Data page checksums are disabled.
flask-dramatiq> 
flask-dramatiq> creating directory /private/tmp/nix-build-python3.10-flask-dramatiq-0.6.0.drv-0/postgresql ... ok
flask-dramatiq> creating subdirectories ... ok
flask-dramatiq> selecting dynamic shared memory implementation ... posix
flask-dramatiq> selecting default max_connections ... 20
flask-dramatiq> selecting default shared_buffers ... 400kB
flask-dramatiq> selecting default time zone ... UTC
flask-dramatiq> creating configuration files ... ok
flask-dramatiq> running bootstrap script ... 2023-10-18 14:41:32.756 UTC [43190] FATAL:  could not create shared memory segment: Operation not permitted
flask-dramatiq> 2023-10-18 14:41:32.756 UTC [43190] DETAIL:  Failed system call was shmget(key=95894065, size=56, 03600).
flask-dramatiq> child process exited with exit code 1
flask-dramatiq> initdb: removing data directory "/private/tmp/nix-build-python3.10-flask-dramatiq-0.6.0.drv-0/postgresql"
error: builder for '/nix/store/xa7m4pmc55h613q22zq3dq4ryahb6azg-python3.10-flask-dramatiq-0.6.0.drv' failed with exit code 1;
       last 10 log lines:
       > creating subdirectories ... ok
       > selecting dynamic shared memory implementation ... posix
       > selecting default max_connections ... 20
       > selecting default shared_buffers ... 400kB
       > selecting default time zone ... UTC
       > creating configuration files ... ok
       > running bootstrap script ... 2023-10-18 14:41:32.756 UTC [43190] FATAL:  could not create shared memory segment: Operation not permitted
       > 2023-10-18 14:41:32.756 UTC [43190] DETAIL:  Failed system call was shmget(key=95894065, size=56, 03600).
       > child process exited with exit code 1
       > initdb: removing data directory "/private/tmp/nix-build-python3.10-flask-dramatiq-0.6.0.drv-0/postgresql"
       For full logs, run 'nix log /nix/store/xa7m4pmc55h613q22zq3dq4ryahb6azg-python3.10-flask-dramatiq-0.6.0.drv'.
error: 1 dependencies of derivation '/nix/store/m4ras65437y6i6m7qm6q4as3q770ayml-fit-trackee-0.7.22.drv' failed to build
```
I'm not sure how to fix it.
