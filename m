From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libportal: add darwin support
Date: Thu, 04 Aug 2022 06:38:44 +0000
Message-ID: <184309.rc937402202@nixpkgs.nixlore.dev>
In-Reply-To: <184309.rc935638521@nixpkgs.nixlore.dev>
References: <184309@nixpkgs.nixlore.dev> <184309.rc935638521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184309#discussion_r937402202
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libportal/default.nix b/pkgs/development/libraries/libportal/default.nix
> @@ -55,6 +55,10 @@ stdenv.mkDerivation rec {
>      "-Dintrospection=${if variant != "qt5" then "true" else "false"}"
>    ];
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace libportal/portal.c --replace "sys/vfs.h" "sys/mount.h"
> +  '';

Added the patch as a file, as well as a link to the PR in the comment.
