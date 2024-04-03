From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Wed, 03 Apr 2024 13:58:23 +0000
Message-ID: <209941.rc1549811833@nixpkgs.nixlore.dev>
In-Reply-To: <209941.rc1549801041@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.rc1549801041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1549811833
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

Sure, but `substituteAllInPlace` is already part of Kdenlive's derivation as this file is already patched similarly for other binaries.
