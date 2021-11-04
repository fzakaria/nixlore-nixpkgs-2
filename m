From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Thu, 04 Nov 2021 15:50:32 +0000
Message-ID: <135966.rc742971560@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.1b4df9de1b74@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.1b4df9de1b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r742971560
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -105,7 +106,27 @@ let
> [...]
> +              <para>
> +                These plugins need to be packaged before use, see example.
> +                Using something like pkgs.wp4nix may be a better option. In a preferably separate directory do e.g.:
> +                `WP_VERSION=5.8 WORKERS=1 wp4nix -t tt1-blocks -p gutenberg,wordpress-seo`
> +                Then you can use the plugins with e.g.
> +                `
> +                  (pkgs.callPackage "''${nixpkgs}/pkgs/servers/web-apps/wordpress/themes-and-plugins" {
> +                    wp4nixDirectory = ../../../wordpress;

this needs to be updated
