From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Wed, 03 Apr 2024 19:28:52 +0000
Message-ID: <209941.rc1550334729@nixpkgs.nixlore.dev>
In-Reply-To: <209941.rc1549801041@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.rc1549801041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1550334729
X-GitHub-Login: SuperSandro2000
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

Can we make this explicit? Using substituteAllInPlace with ambient variables is kinda surpising.
