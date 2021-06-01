From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 11:30:12 +0000
Message-ID: <125180.rc643017637@nixpkgs.nixlore.dev>
In-Reply-To: <125180.rc643010834@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev> <125180.rc643010834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#discussion_r643017637
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome/misc/gnome-flashback/default.nix
> @@ -155,15 +156,38 @@ let
> [...]
> +          };
>  
> -            exec ${gnome-session}/bin/gnome-session --session=gnome-flashback-${wmName} "$@"
> -          '';
> +          executable = stdenv.mkDerivation {
> +            name = "gnome-flashback-${wmName}";
> +            nativeBuildInputs = [ wrapGAppsHook ];
> +            buildInputs = [ glib gnome-panel gnome-flashback ] ++ panelModulePackages;

Sorry, meant `nativeBuildInputs`. Should probably take a nap. Though it might actually be propagated, not sure.
