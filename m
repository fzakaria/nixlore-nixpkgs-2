From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fnm doesn't work without steam-run
Date: Tue, 22 Nov 2022 19:38:04 +0000
Message-ID: <202401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202401
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
node binaries installed with fnm are not patched.

Tried both `unstable` and `22.05`.

### Steps To Reproduce
Steps to reproduce the behavior:
```bash
nix-shell -p fnm steam-run
eval "$(fnm env --use-on-cd)"
fnm use v16.0.0
node --version # broken
steam-run node --version
v16.0.0
```
### Expected behavior
It should work without steam-run

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.9, NixOS, 22.05 (Quokka), 22.05.git.cf63ade6f74`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - nixpkgs: `/persist/home/pearman/dev/jankaifer/nixos/modules/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202401
