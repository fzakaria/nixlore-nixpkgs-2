From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lemmy 0.17.3 crashes with "Couldn't run DB Migrations"
Date: Fri, 09 Jun 2023 17:35:13 +0000
Message-ID: <236890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236890
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Lemmy crashes with error "Couldn't run DB Migrations"

### Steps To Reproduce
Steps to reproduce the behavior:

In the /etc/nixos/configuration.nix
```
  systemd.services.lemmy.environment.RUST_BACKTRACE = "full";
  services.lemmy = {
    enable = true;
    database.createLocally = true;
    settings = {
      hostname = "localhost";
    };
  };
```
### Expected behavior
Service to not crash.

### Additional context
journal -u lemmy
```
Jun 09 20:30:19 matej70 systemd[1]: Starting Lemmy server...
Jun 09 20:30:19 matej70 systemd[1]: Started Lemmy server.
Jun 09 20:30:19 matej70 lemmy_server[35149]: 2023-06-09T17:30:19.702126Z  INFO lemmy_db_schema::utils: Running Database migrations (This may take a long time)...
Jun 09 20:30:19 matej70 lemmy_server[35149]: thread 'main' panicked at 'Couldn't run DB Migrations', crates/db_schema/src/utils.rs:165:25
Jun 09 20:30:19 matej70 lemmy_server[35149]: stack backtrace:
Jun 09 20:30:19 matej70 lemmy_server[35149]:    0:     0x5569204c057e - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:    1:     0x55691ec07ffe - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:    2:     0x5569204d4685 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:    3:     0x5569204c0355 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:    4:     0x5569204d4f2f - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:    5:     0x5569204d4bf1 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:    6:     0x5569204d53af - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:    7:     0x5569204c0bc5 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:    8:     0x5569204c0686 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:    9:     0x5569204d50a2 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   10:     0x55691ea206a3 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   11:     0x55691fc86909 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   12:     0x55692012c2e8 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   13:     0x55692014e333 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   14:     0x5569201ccf7f - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   15:     0x55692014d261 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   16:     0x5569201cc7ac - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   17:     0x556920150305 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   18:     0x55692011eda6 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   19:     0x55692016b603 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   20:     0x5569204ca896 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   21:     0x556920150365 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   22:     0x7f9e6ec3dace - __libc_start_call_main
Jun 09 20:30:19 matej70 lemmy_server[35149]:   23:     0x7f9e6ec3db89 - __libc_start_main@@GLIBC_2.34
Jun 09 20:30:19 matej70 lemmy_server[35149]:   24:     0x55691ea64145 - <unknown>
Jun 09 20:30:19 matej70 lemmy_server[35149]:   25:                0x0 - <unknown>
Jun 09 20:30:19 matej70 systemd[1]: lemmy.service: Main process exited, code=exited, status=101/n/a
Jun 09 20:30:19 matej70 systemd[1]: lemmy.service: Failed with result 'exit-code'.
```
### Notify maintainers

@happysalada
@marcusramberg

### Metadata
```console
❯  nixmy nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.11 (Tapir), 23.11.20230608.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/home/matejc/workarea/nixpkgs`
```
nixpkgs: https://github.com/matejc/nixpkgs/commits/mylocal251

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236890
