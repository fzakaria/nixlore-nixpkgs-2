From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot run postfix test interactively with single-user Nix
Date: Wed, 16 Nov 2022 17:14:55 +0000
Message-ID: <201524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201524
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The service `postfix-setup` fails but only when run from the interactive test driver.

### Steps To Reproduce
```console
$ nix-build -A nixosTests.postfix
[...succeeds...]
$ nix-build -A nixosTests.postfix.driverInteractive
$ result/bin/nixos-test-driver
>>> test_script()
[...]
unit "postfix.service" is inactive and there are no pending jobs
>>> print(*machine.execute("systemctl status postfix-setup"))
3 × postfix-setup.service - Setup for Postfix mail server
     Loaded: loaded (/etc/systemd/system/postfix-setup.service; linked; preset: enabled)
     Active: failed (Result: exit-code) since Wed 2022-11-16 17:06:28 UTC; 36s ago
    Process: 691 ExecStart=/nix/store/87dymimi5wnwkz00sj9vdab66cxynzi3-unit-script-postfix-setup-start/bin/postfix-setup-start (code=exited, status=1/FAILURE)
   Main PID: 691 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 48ms

Nov 16 17:06:26 machine systemd[1]: Starting Setup for Postfix mail server...
Nov 16 17:06:27 machine postfix-setup-start[727]: postalias: fatal: open database /var/lib/postfix/conf/aliases.db: Permission denied
Nov 16 17:06:27 machine postfix/postalias[727]: fatal: open database /var/lib/postfix/conf/aliases.db: Permission denied
Nov 16 17:06:28 machine systemd[1]: postfix-setup.service: Main process exited, code=exited, status=1/FAILURE
Nov 16 17:06:28 machine systemd[1]: postfix-setup.service: Failed with result 'exit-code'.
Nov 16 17:06:28 machine systemd[1]: Failed to start Setup for Postfix mail server.
```
### Expected behavior
Test should succeed, regardless whether it's run interactively or not.

### Screenshots
N/A

### Additional context
Probably related but doesn't have a lot of context and is closed without comment: https://github.com/NixOS/nixpkgs/issues/25113

### Notify maintainers

@mweinelt @globin @dotlambda @nlewo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-52-generic, Ubuntu, 20.04.5 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(henri): `"nixpkgs"`
 - nixpkgs: `/home/henri/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201524
