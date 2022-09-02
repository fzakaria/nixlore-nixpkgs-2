From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix glibc locales on cross endian
Date: Fri, 02 Sep 2022 21:27:53 +0000
Message-ID: <188381.rc962024368@nixpkgs.nixlore.dev>
In-Reply-To: <188381.patch.81c37edce4ce@nixpkgs.nixlore.dev>
References: <188381@nixpkgs.nixlore.dev> <188381.patch.81c37edce4ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188381#discussion_r962024368
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
> @@ -19,19 +19,26 @@ callPackage ./common.nix { inherit stdenv; } {
> [...]
> -      mkdir -p $TMPDIR/"${buildPackages.glibc.out}/lib/locale"
> +  LOCALEDEF_FLAGS = [
> +    # Awful hack: `localedef' doesn't allow the path to `locale-archive'
> +    # to be overriden, but you *can* specify a prefix, i.e. it will use
> +    # <prefix>/<path-to-glibc>/lib/locale/locale-archive.  So we use
> +    # /tmp as a prefix, meaning that the locale-archive is placed in
> +    # /tmp/nix/store/...-glibc-.../lib/locale/locale-archive.
> +    "--prefix=/tmp"

Alternatively you could keep `--prefix='$TMPDIR'` inlined below and have here only static `--{little,big}-endian` flags appended via an extra variable. That way you could shrink the diff down to 2 lines and make it less scary :)

On `locale-archive` portability. My understanding is that it's format is optimised for a direct `mmap()` from disk to be readily usable. It's `struct __locale_data` is the following: https://sourceware.org/git/?p=glibc.git;a=blob;f=locale/localeinfo.h;h=fd43033a1915a0356ce6b776a4c8fead4866086c;hb=HEAD#l49

Do you know if is careful enough to generate valid locale archive for 32-bit system from 64-bit system? Probably the best test would be from `x86_64` (64-bit LE, 4-byte `int` natural alignment) to `m68k` (32-bit BE, 2-byte unusual `int` alignment) and run cross-compiled `hello` under `qemu-m68k`.
