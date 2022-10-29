From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PostgreSQL tests fail on Hydra (darwin)
Date: Sat, 29 Oct 2022 16:38:58 +0000
Message-ID: <198495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198495
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *python310Packages.asyncpg* or *haskellPackages.beam-postgres*

### Build log

https://hydra.nixos.org/build/196136928/nixlog/1
```
The files belonging to this database system will be owned by user "_nixbld10".
This user must also own the server process.

The database cluster will be initialized with locale "en_US.UTF-8".
The default text search configuration will be set to "english".

Data page checksums are disabled.

fixing permissions on existing directory /private/tmp/nix-build-python3.10-asyncpg-0.26.0.drv-0/tmpp51euxf6 ... ok
creating subdirectories ... ok
selecting dynamic shared memory implementation ... posix
selecting default max_connections ... 20
selecting default shared_buffers ... 400kB
selecting default time zone ... UTC
creating configuration files ... ok
running bootstrap script ... 2022-10-21 12:31:53.242 UTC [87122] FATAL:  could not create shared memory segment: Cannot allocate memory
2022-10-21 12:31:53.242 UTC [87122] DETAIL:  Failed system call was shmget(key=393762437, size=56, 03600).
2022-10-21 12:31:53.242 UTC [87122] HINT:  This error usually means that PostgreSQL's request for a shared memory segment exceeded your kernel's SHMALL parameter.  You might need to reconfigure the kernel with larger SHMALL.
        The PostgreSQL documentation contains more information about shared memory configuration.
child process exited with exit code 1
```
### Additional context

https://dansketcher.com/2021/03/30/shmmax-error-on-big-sur/

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198495
