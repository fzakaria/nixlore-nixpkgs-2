From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcre test fails on armv7l-linux
Date: Sun, 21 Aug 2022 10:57:22 +0000
Message-ID: <187720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187720
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. on linux machine add `armv7l-linux` to the `extra-platforms` config in `/etc/nix/nix.conf`
2. try to build pcre package: `nix-build '<nixpkgs>' -A pcre --argstr system armv7l-linux`
3. got an error on check phase

### Build log
Ive build it with `nix-shell ... && unpackPhase && patchPhase && configurePhase && buildPhase && checkPhase`  but result is the same as running `nix-builx ...`: https://gist.github.com/tanshihaj/c5c4beef9724cb6921427fc2818b01b8

### Additional context
Testing system of pcre project a bit complicated, cannot understand what goes wrong (even understanding which exactly test failed is not easy). If there anyone who understands how to debut it that would be great if he will help me.

### Metadata
```console
[root@nixos:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60, NixOS, 22.05 (Quokka), 22.05.2583.00e376e3f3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187720
