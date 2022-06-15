From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgbackup unit fails if borg issues any warnings
Date: Wed, 15 Jun 2022 08:47:59 +0000
Message-ID: <177733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177733
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`borg` uses exit code 1 to indicate not errors, but warnings, which are not fatal to the program (see https://borgbackup.readthedocs.io/en/stable/usage/general.html#return-codes).

Since `systemd.services.*.script` is prefixed by `set -e`, this makes the backup script exit after e.g. `borg create`, even though it should continue. 

The default silent behavior of borg also made this failure more mysterious. I needed to set `extraCreateArgs = "--verbose";` to get Borg to log the warning.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a `borgbackup.jobs.foo`
2. The unit will occasionally exit with an error as Borg issues warnings. One warning I encounter frequently is this in `borg create`:
```
/root/.config/borg/security/048c71a26c7d15b4890012f52aa70a0f97f0e8d5c0603a8a006baf497a698116/nonce: file changed while we backed it up
```
  which happens if you try to back-up the home directory of the user that Borg is running as (`/root` when running as `root`).
3. The unit exits early, does not execute prune, `postCreate`, etc. and is marked as failed.

### Expected behavior
The script of borgbackup unit should continue even after receiving exit code of 1 from an individual `borg` command.

### Notify maintainers

@dotlambda 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[root@calor:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05-11e805f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/store/hm5n6bfsl9grg6r2fxynyrxv896wq5x4-1390c1iw8j28msp2k2pbamq6mqjpgw03-nixos-22.05-2022-06-07`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177733
