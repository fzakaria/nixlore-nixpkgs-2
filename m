From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libportal: add darwin support
Date: Tue, 02 Aug 2022 14:56:50 +0000
Message-ID: <184309.rc935702004@nixpkgs.nixlore.dev>
In-Reply-To: <184309.rc935638521@nixpkgs.nixlore.dev>
References: <184309@nixpkgs.nixlore.dev> <184309.rc935638521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184309#discussion_r935702004
X-GitHub-Login: jtojnar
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

In GNOME, we group postPatch with the other phases and hooks, see https://github.com/jtojnar/nixpkgs-hammering/blob/0c54b7121a21f79e580773a46fc8d51482dc1d1c/explanations/attribute-ordering.md. But +1 for upstreaming the change.
