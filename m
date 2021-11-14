From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _7zz: 22.00 -> 22.01; build on macOS
Date: Sun, 14 Nov 2021 19:47:26 +0000
Message-ID: <146010.rc748899687@nixpkgs.nixlore.dev>
In-Reply-To: <146010.patch.d383e90ace64@nixpkgs.nixlore.dev>
References: <146010@nixpkgs.nixlore.dev> <146010.patch.d383e90ace64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146010#discussion_r748899687
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -1,23 +1,30 @@
> [...]
> -  # to build with the optimized assembler but that doesn't support building with
> -  # GCC: https://github.com/nidud/asmc/issues/8
> -  makefile = "../../cmpl_gcc.mak"; # "../../cmpl_gcc_x64.mak";
> +  inherit makefile;
>  
> -  NIX_CFLAGS_COMPILE = [ "-Wno-error=maybe-uninitialized" ];
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error=maybe-uninitialized" ] ++
> +    lib.optional stdenv.cc.isClang "-Wno-unknown-warning-option";

Without this we have multiple errors for unknown options in `clang`. However, I think this only happens because our Clang is old.

Maybe once [this PR is merged](https://github.com/NixOS/nixpkgs/pull/126411), we can remove this option.
