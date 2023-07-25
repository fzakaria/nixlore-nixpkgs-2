From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cc-wrappers inconsistently treats `-idirafter` between native and cross-compilers
Date: Tue, 25 Jul 2023 23:08:58 +0000
Message-ID: <245455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245455
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This works:
```
$ printf '#error "DO NOT INCLUDE ME"' > stdio.h
$ nix shell nixpkgs#stdenv.cc
$$ printf "#include <stdio.h>" | gcc -E - -o - -idirafter . >/dev/null; echo $?
0
```
This does not:
```
$ printf '#error "DO NOT INCLUDE ME"' > stdio.h
$ nix shell nixpkgs#pkgsCross.aarch64-multiplatform.stdenv.cc
$$ printf "#include <stdio.h>" | aarch64-unknown-linux-gnu-gcc -E - -o - -idirafter . >/dev/null; echo $?
In file included from <stdin>:1:
./stdio.h:1:2: error: #error "DO NOT INCLUDE ME"
    1 | #error "DO NOT INCLUDE ME"
      |  ^~~~~
1
```
### Expected behavior
Both should work: `-idirafter` should have a preference below system headers (as it does for ~unwrapped `gcc`and~ other linux distributions).

~It's a side-effect of `cc-wrapper` using `-idirafter` to inject `libc` headers into a reasonable place. But this fails this override semantics.~ UPDATE: I'm not sure what exactly causes it. Maybe it's a `--with-headers=` or `--with-native-system-header-dir=` side-effect. Needs a research.

Practically this causes issues in other packages like `ubootTools` and various attempts at using include injection like https://github.com/NixOS/nixpkgs/pull/219421

### Additional context
Add any other context about the problem here.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.3, NixOS, 23.11 (Tapir), 23.11.20230725.4076c4f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `""`
 - channels(slyfox): `""`
 - nixpkgs: `/run/current-system/sw/share/nixos-flakes/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245455
