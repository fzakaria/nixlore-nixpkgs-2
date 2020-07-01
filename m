From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make -nostdinc work as intended
Date: Wed, 01 Jul 2020 21:00:07 +0000
Message-ID: <91974.rc448613587@nixpkgs.nixlore.dev>
In-Reply-To: <91974.patch.96092dc93640@nixpkgs.nixlore.dev>
References: <91974@nixpkgs.nixlore.dev> <91974.patch.96092dc93640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91974#discussion_r448613587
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

Still waiting for the test to build, but I am positive.
