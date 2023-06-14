From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mips64-linux: declare it an n32 ABI target
Date: Wed, 14 Jun 2023 22:12:00 +0000
Message-ID: <237815.rc1230225538@nixpkgs.nixlore.dev>
In-Reply-To: <237815.rc1230203170@nixpkgs.nixlore.dev>
References: <237815@nixpkgs.nixlore.dev> <237815.rc1230203170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237815#discussion_r1230225538
X-GitHub-Login: trofi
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

And `pkgs/development/compilers/gcc/common/platform-flags.nix` already contains the equivalent code:

```nix
(lib.optional targetPlatform.isMips64n32 "--disable-libsanitizer") # libsanitizer does not compile on mips64n32
```

That explains why `pkgsCross.mips64-linux-gnuabin32` is able to compile. Maybe we should just fix the predicate here.
