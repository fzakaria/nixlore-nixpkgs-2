From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Passing -fuse-ld=* to cross gcc does not work
Date: Tue, 12 Sep 2023 06:12:39 +0000
Message-ID: <254681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254681
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Passing `-fuse-ld=*` to a cross `gcc` is just silently ignored, and the BFD `ld` is still being used.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Go into `nix shell nixpkgs#pkgsCross.gnu32.buildPackages.{gcc,llvmPackages_latest.bintools}`
2. `i686-unknown-linux-gnu-gcc -fuse-ld=lld -o hello hello.c`
3. `readelf --string-dump=.comment hello`
```
String dump of section '.comment':
  [     0]  GCC: (GNU) 12.3.0
```
### Expected behavior

The `.comment` section showing that the binary has been linked by LLD.

Using `pkgsCross.gnu32.buildPackages.llvmPackages_latest.{clang,bintools}` I'm able to select the linker used by `clang`, so this appears to be a `gcc`-exclusive problem
```console
$ i686-unknown-linux-gnu-clang -fuse-ld=lld -o hello hello.c
$ readelf --string-dump=.comment hello                                                                                                      

String dump of section '.comment':
  [     0]  clang version 16.0.6
  [    16]  GCC: (GNU) 12.3.0
  [    28]  Linker: LLD 16.0.6

$ i686-unknown-linux-gnu-clang -fuse-ld=bfd -o hello hello.c
$ readelf --string-dump=.comment hello                                                                                                      

String dump of section '.comment':
  [     0]  GCC: (GNU) 12.3.0
  [    12]  clang version 16.0.6
```
This is also not a problem in non-cross `gcc`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

The only difference I can find between the cross and non-cross case is that the cross `gcc` is configured with `--with-ld=${bintools}/bin/${config}-ld`, since almost six and a half years ago at #25232.

https://github.com/NixOS/nixpkgs/blob/79aa627be641fec02ae77997d1238a2f4514691b/pkgs/development/compilers/gcc/common/configure-flags.nix#L60

`strace`ing the cross gcc reveals that it only ever tried finding `{config}-ld.lld` in the pre-configured place, failing, and (seemingly) falling back to just `{config}-ld` without even considering any `ld.lld` in `PATH`.
```
227759 access("/nix/store/...-i686-unknown-linux-gnu-binutils-wrapper-2.40/bin/i686-unknown-linux-gnu-ld.lld", X_OK) = -1 ENOENT (No such file or directory)
227759 access("/nix/store/...-i686-unknown-linux-gnu-binutils-wrapper-2.40/bin/i686-unknown-linux-gnu-ld", X_OK) = 0
```
Cc'ing author of #25232 @Ericson2314 in case you have any idea what we can do about this situation. Also so that any fix we come up with doesn't rebreak what you tried to fix.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254681
