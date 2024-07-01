From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Mon, 01 Jul 2024 14:54:06 +0000
Message-ID: <209941.rc1661179647@nixpkgs.nixlore.dev>
In-Reply-To: <209941.rc1549801041@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.rc1549801041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1661179647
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

I added an `env` in case you find it clearer, hopefully it will not introduce side effects (but after a quick test it seems to work). Any larger refactoring should be done in a different PR.
