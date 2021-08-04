From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pkgs/development: deprecate phases
Date: Wed, 04 Aug 2021 15:37:49 +0000
Message-ID: <132449.rc682733615@nixpkgs.nixlore.dev>
In-Reply-To: <132449.rc682566245@nixpkgs.nixlore.dev>
References: <132449@nixpkgs.nixlore.dev> <132449.rc682566245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132449#discussion_r682733615
X-GitHub-Login: Stunkymonkey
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

sure but `runHook preBuild` was missing. I added it and removed the `preBuildPhases = ["preBuild"];`
