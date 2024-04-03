From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Wed, 03 Apr 2024 19:41:05 +0000
Message-ID: <209941.rc1550347228@nixpkgs.nixlore.dev>
In-Reply-To: <209941.rc1549801041@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.rc1549801041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1550347228
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdenlive/default.nix b/pkgs/applications/kde/kdenlive/default.nix
> @@ -80,13 +82,14 @@ mkDerivation {
> [...]
>    # doesn't find them. See:
>    # https://github.com/NixOS/nixpkgs/issues/83885
> -  patches = [ ./dependency-paths.patch ];
> +  patches = [ ./dependency-paths.patch ] ++ lib.optional enableGlaxnimate ./dependency-paths-glaxnimate.patch;
>  
> -  inherit mediainfo;
> +  # Needed to replace @glaxnimate@ by its path
> +  inherit mediainfo glaxnimate;

What do you mean? substituteAllInPlace just expects these variables to be in the environment (whether this is good or not is discussed [here](https://github.com/NixOS/nixpkgs/issues/237216), but so far no agreement has been reached), and my goal was just to implement this fix following what kdenlive's package is already doing, as I don't want to risk adding bugs doing some sort of refactoring. Or do you mean to put them in `env = {}` to make it somewhat clearer?
