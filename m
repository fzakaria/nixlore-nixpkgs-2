From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6.qtdeclatative failing due to problematic linkage with duktape
Date: Fri, 22 Jul 2022 05:11:35 +0000
Message-ID: <182427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182427
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. see https://hydra.nixos.org/build/184735263

### Build log
```
/build/qtdeclarative-everywhere-src-6.3.1/build/libexec/qmlcachegen: Relink `/nix/store/qlzy6szczc4glp0p18vafppsnzssz5ph-duktape-2.7.0/lib/libduktape.so.207' with `/nix/store/mhhlymrg2m70r8h94cwhv2d7a0c8l7g6-glibc-2.34-210/lib/libm.so.6' for IFUNC symbol `ceil'
```
### Additional context
The regression is directly caused by https://github.com/NixOS/nixpkgs/pull/181917, and the root cause is `duktape` the library is not properly linked, upstream issue: https://github.com/svaarala/duktape/issues/2464

### Notify maintainers

@fgaz
@ajs124
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182427
