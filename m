From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mips64-linux: declare it an n32 ABI target
Date: Wed, 14 Jun 2023 21:56:57 +0000
Message-ID: <237815.rc1230210933@nixpkgs.nixlore.dev>
In-Reply-To: <237815.rc1230203170@nixpkgs.nixlore.dev>
References: <237815@nixpkgs.nixlore.dev> <237815.rc1230203170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237815#discussion_r1230210933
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

Yeah, narrowing it down to `n32` ABI sounds reasonable. Would be nice if our `isMips64n32` helper worked as is. Not sure if it's broken helper or I'm using it incorrectly:

```
$ nix repl . --argstr crossSystem mips64-linux

nix-repl> stdenv.targetPlatform.config
"mips64-unknown-linux-gnu"

nix-repl> stdenv.targetPlatform.isMips64n32 # (was stdenv.hostPlatform.isMips64n32 before)

false
```
