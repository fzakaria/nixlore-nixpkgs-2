From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix -qt build
Date: Thu, 12 May 2022 12:32:39 +0000
Message-ID: <172451.rc871322046@nixpkgs.nixlore.dev>
In-Reply-To: <172451.patch.451135d15e7e@nixpkgs.nixlore.dev>
References: <172451@nixpkgs.nixlore.dev> <172451.patch.451135d15e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172451#discussion_r871322046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -347,44 +451,128 @@ in (mkDrv rec {
> [...]
> +    gdb
> +    jdk
> +    libtool
> +    pkg-config
> +  ]
> +  ++ [ (if kdeIntegration then wrapQtAppsHook else wrapGAppsHook) ];
> +
> +  buildInputs = with xorg; [

Can we move with xorg to xorg packages only?
