From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system-wide `localSystem.gcc.arch` and nondeterminism
Date: Sun, 29 Aug 2021 02:28:23 +0000
Message-ID: <136072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136072
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although the system-wide `localSystem.gcc.arch`, which adds something like `-march=skylake` to the `gcc` and `clang` command lines, works more or less fine (and has a long history on Gentoo), it still has minor problems with legacy software.

> For example, `fontforge` produces different fonts when compiling with AVX2 enabled, and the difference is not just a different order of the file sections (like it was in `glibc` vs. `musl` case), but the coordinates of some points differ by 1 pixel.
> ```
> # nix hash-path --type sha256 --base32 $(
>     nix-build -E 'with (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/release-21.05.tar.gz) {
>                   }).pkgs; [ dejavu_fonts.full-ttf ]'
>   )
> 
> 15b6dd47qi02xn4www097dhkmw5z8jf5ww150pzgqz0cr5ims5hq
> 
> # nix hash-path --type sha256 --base32 $(
>     nix-build -E 'with (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/release-21.05.tar.gz) {
>                     overlays = [
>                       (self: super: { fontforge=super.fontforge.overrideDerivation(_: {NIX_CFLAGS_COMPILE="-march=skylake";}); })
>                     ];
>                   }).pkgs; [ dejavu_fonts.full-ttf ]'
>   )
> 
> 1hnzk8jdvdplrnpmcp07aasg16l5dv18b4hfb6qpfqbhsng5zcrx
> 
> # nix hash-path --type sha256 --base32 $(
>     nix-build -E 'with (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/release-21.05.tar.gz) {
>                     localSystem = {
>                       system    = "x86_64-linux";
>                       gcc.arch = "skylake";
>                     };
>                   }).pkgs; [ dejavu_fonts.full-ttf ]'
>   )
> 
> 1hnzk8jdvdplrnpmcp07aasg16l5dv18b4hfb6qpfqbhsng5zcrx
> ```
> It's hard to say how many more of similar bugs there are and how serious they are, if the first one we discovered only a few years later. With a bit older `nixpkgs` I got 3 different fonts: "without AVX", "with AVX" and "with AVX2"; on `21.05+` only AVX2 issue is reproducible. Just a sign that it is not a single bug to kill.


**Maybe it makes sense to enable propagation of `localSystem.gcc.arch` into `gcc`'s `-march=${localSystem.gcc.arch}` only for derivations like `tensorflow` or `clickhouse` which are designed for modern CPUs and disable it by default ?**

This would also improve the use of `cache.nixos.org`, since older packages - most packages - could be downloaded even if system-wide `localSystem.gcc.arch` is set, which would increase the adoption of `localSystem.gcc.arch`.  And for those already using `localSystem.gcc.arch`, it would be an incentive to put the exact processor types in there instead of older ones trying to reduce the diversity of CPU types in order to cut down the number of packages that need to be built locally.

PS. there is a space for intermediate solutions: system-wide `-msse4.2 -maes` might be a safe bet for all `westmere+` CPUs, but system-wide `-mavx`, `-mavx2`, `-mfma`, ... (explicit or via `-march=...`) looks risky.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136072
