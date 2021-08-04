From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pkgs/development: deprecate phases
Date: Wed, 04 Aug 2021 12:26:12 +0000
Message-ID: <132449.rc682566245@nixpkgs.nixlore.dev>
In-Reply-To: <132449.patch.e7a35cdb31f8@nixpkgs.nixlore.dev>
References: <132449@nixpkgs.nixlore.dev> <132449.patch.e7a35cdb31f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132449#discussion_r682566245
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
> @@ -153,7 +153,8 @@ let
>          }
>        '';
>  
> -      phases = [ "preBuild" "buildPhase" "installPhase" ];
> +      dontUnpack = true;
> +      preBuildPhases = ["preBuild"];

This shouldn't be necessary unless the `buildPhase` is missing `runHook preBuild`. Can you trying building without this?
