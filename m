From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Wed, 11 Jan 2023 13:35:47 +0000
Message-ID: <209063.rc1066999861@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062971193@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062971193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1066999861
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -109,12 +106,13 @@ let
> [...]
> -
> +  # The bootstrap process proceeds in several steps. Our high-level plan
> +  # is the following:
> +  #
> +  # - build binutils with bootstrapTools
> +  # - build gcc with bootstrapTools
> +  # - build glibc with bootstrapTools + gcc from nixpkgs (embed libgcc_s.so.1)
> +  # - build gcc with nixpkgs toolchain

`gcc-8` seems to recognize at least those 2 I tried:
```
$ nix-shell -E 'with import <nixpkgs> {}; pkgs.mkShell.override { stdenv = pkgs.gcc8Stdenv; } {}'

$ gcc -v
Using built-in specs.
COLLECT_GCC=/nix/store/m8hkk78wvnqa0pr5162b0vx26rl5lvvw-gcc-8.5.0/bin/gcc
COLLECT_LTO_WRAPPER=/nix/store/m8hkk78wvnqa0pr5162b0vx26rl5lvvw-gcc-8.5.0/libexec/gcc/x86_64-unknown-linux-gnu/8.5.0/lto-wrapper
Target: x86_64-unknown-linux-gnu
Configured with: 
Thread model: posix
gcc version 8.5.0 (GCC) 

$ printf "int main() {}" | gcc -x c -c - -o /dev/null -mavx2 -mmovbe

$ echo $?
0
```
