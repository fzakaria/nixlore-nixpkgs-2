From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.cubical: clean up
Date: Thu, 12 Jan 2023 20:44:54 +0000
Message-ID: <210405.rc1068636473@nixpkgs.nixlore.dev>
In-Reply-To: <210405.rc1068634644@nixpkgs.nixlore.dev>
References: <210405@nixpkgs.nixlore.dev> <210405.rc1068634644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210405#discussion_r1068636473
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
> @@ -11,15 +11,15 @@ mkDerivation rec {
> [...]
> +  LC_ALL = "C.UTF-8";
>  
>    # The cubical library has several `Everything.agda` files, which are
>    # compiled through the make file they provide.
> -  nativeBuildInputs = [ ghc glibcLocales ];
> +  nativeBuildInputs = [ ghc ];
>    buildPhase = ''
> +    runHook preBuild

Is there a reason we need to include this then? Is it just generally a good idea?
