From: "utsl42" <utsl42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ld.gold crashes or produces broken executables
Date: Fri, 23 Oct 2020 18:54:51 +0000
Message-ID: <101490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101490
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**gold fails with pkgsMusl**
As described in #49071, but the -pie workaround seems to no longer work.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-build -E 'let pkgs = (import <nixpkgs> {}).pkgsMusl; in pkgs.hello.overrideDerivation(_: {CFLAGS="-fuse-ld=gold";})'
2. nix-build -E 'let pkgs = (import <nixpkgs> {}).pkgsMusl; in pkgs.llvm_9'
All versions of llvm I tested failed tests, due to gold breaking.
3. nix-build -E 'let pkgs = (import <nixpkgs> {}).pkgsMusl; in pkgs.hello.overrideDerivation(_: {CFLAGS="-fuse-ld=gold -fPIE -pie";})'
Suggested in #49071 also fails.

**Expected behavior**
gold should neither crash nor produce broken executables

**Additional context**
See also issues #49071, #94228, #96890, #84670

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.09beta992.7badbf18c45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09beta992.7badbf18c45"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101490
