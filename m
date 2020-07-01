From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make -nostdinc work as intended
Date: Wed, 01 Jul 2020 22:05:14 +0000
Message-ID: <91974.rc448640314@nixpkgs.nixlore.dev>
In-Reply-To: <91974.rc448613587@nixpkgs.nixlore.dev>
References: <91974@nixpkgs.nixlore.dev> <91974.rc448613587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91974#discussion_r448640314
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
> @@ -45,6 +45,12 @@ in stdenv.mkDerivation {
>      NIX_LDFLAGS="-L$NIX_BUILD_TOP/foo/lib -rpath $NIX_BUILD_TOP/foo/lib" $CC -lfoo -o ldflags-check ${./ldflags-main.c}
>      ./ldflags-check
>  
> +    printf "Check whether -nostdinc and -nostdinc++ is handled correctly" >&2
> +    $CC -nostdinc -o nostdinc-main nostdinc-main.c

This breaks currently the linker,
Not quite sure why though....
```
/nix/store/ja5wbdpcqbfbpidgl4k08pwjqxsgynm2-binutils-2.31.1/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/ja5wbdpcqbfbpidgl4k08pwjqxsgynm2-binutils-2.31.1/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/ja5wbdpcqbfbpidgl4k08pwjqxsgynm2-binutils-2.31.1/bin/ld: cannot find crti.o: No such file or directory
/nix/store/ja5wbdpcqbfbpidgl4k08pwjqxsgynm2-binutils-2.31.1/bin/ld: cannot find crti.o: No such file or directory
collect2: error: ld returned 1 exit status
```
