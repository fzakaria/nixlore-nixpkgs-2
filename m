From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc 8.x: fix cross compilation to windows
Date: Mon, 02 Aug 2021 00:49:36 +0000
Message-ID: <132199.rc680593743@nixpkgs.nixlore.dev>
In-Reply-To: <132199.rc680348913@nixpkgs.nixlore.dev>
References: <132199@nixpkgs.nixlore.dev> <132199.rc680348913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132199#discussion_r680593743
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -105,6 +105,8 @@ let
>      GhcRtsHcOpts += -fPIC
>    '' + lib.optionalString targetPlatform.useAndroidPrebuilt ''
>      EXTRA_CC_OPTS += -std=gnu99
> +  '' + lib.optionalString targetPlatform.isWindows ''
> +    SplitSections = NO

This was done because there was a "too many sections" error otherwise. Took the change from https://github.com/input-output-hk/haskell.nix/blob/531c9f4cac0e335db245849df3b5036973826d36/compiler/ghc/default.nix#L126-L128

Though after looking it into it a bit more, it seems this could be fixed with `"-Wa,-mbig-obj"`, but I can't figure out where to pass those flags.
