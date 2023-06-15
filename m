From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mips64-linux: declare it an n32 ABI target
Date: Thu, 15 Jun 2023 03:22:48 +0000
Message-ID: <237815.rc1230377078@nixpkgs.nixlore.dev>
In-Reply-To: <237815.rc1230203170@nixpkgs.nixlore.dev>
References: <237815@nixpkgs.nixlore.dev> <237815.rc1230203170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237815#discussion_r1230377078
X-GitHub-Login: ghost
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

https://github.com/NixOS/nixpkgs/commit/6cec03027a07162b1fe1d5bfd61c98e98eb5c316 looked like the right solution; I'm testing that right now...
