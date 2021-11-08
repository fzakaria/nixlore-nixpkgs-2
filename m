From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chia complains about unprotected TLS CA bundle
Date: Mon, 08 Nov 2021 20:51:34 +0000
Message-ID: <145111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145111
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A warning appears and some commands appear to fail.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixos#chia
1. `chia init` NOTE: this will create junk in ~/.chia
2. `chia show`
3. ...

### Expected behavior
No such error

### Additional context
Add any other context about the problem here.
I think the build process might be non-deterministic in producing these file permissions. In any case, the hydra derivation `/nix/store/h6rv6sm5q3a6lih46p5z43z4xpgf88v8-chia-1.2.10` has the symptoms
```
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@             WARNING: UNPROTECTED SSL FILE!              @
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
Permissions 0555 for '/nix/store/h6rv6sm5q3a6lih46p5z43z4xpgf88v8-chia-1.2.10/lib/python3.9/site-packages/mozilla-ca/cacert.pem' are too open. Expected 0644
One or more SSL files were found with permission issues.
Run `chia init --fix-ssl-permissions` to fix issues.
```
Contrary to what the message says, `chia init --fix-ssl-permissions` cannot fix it since it is in the read-only store.
Security-wise, the warning seems spurious, but it is disruptive nonetheless.

### Notify maintainers
@lourkeur @Atemu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.77, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/store/94hsmqk3nrx26yd46crlw5aygiya6pj4-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - chia
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145111
