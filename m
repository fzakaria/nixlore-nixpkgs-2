From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc12: disable libsanitizer for mips64
Date: Tue, 20 Jun 2023 10:42:05 +0000
Message-ID: <238716.rc1235079385@nixpkgs.nixlore.dev>
In-Reply-To: <238716.r1487844924@nixpkgs.nixlore.dev>
References: <238716@nixpkgs.nixlore.dev> <238716.r1487844924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238716#discussion_r1235079385
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
> @@ -288,7 +288,10 @@ lib.pipe (stdenv.mkDerivation ({
>  
>    configurePlatforms = [ "build" "host" "target" ];
>  
> -  configureFlags = callFile ../common/configure-flags.nix { };
> +  configureFlags = callFile ../common/configure-flags.nix { }
> +    # On mips64-unknown-linux-gnu libsanitizer defines collide with
> +    # glibc's definitions and fail the build. It was fixed in gcc-13+.
> +    ++ lib.optionals targetPlatform.isMips [ "--disable-libsanitizer" ];

You'd rather disable it across the board on MIPS, rather than just the MIPS platforms it affects (IIRC, ones without an explicit ABI)?  (I have no opinion — you're the one who actually uses MIPS!)
