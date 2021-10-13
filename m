From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Wed, 13 Oct 2021 20:28:03 +0000
Message-ID: <135966.rc728422434@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r728422434
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/themes-and-plugins/default.nix b/pkgs/servers/web-apps/wordpress/themes-and-plugins/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +# Licensed under: MIT
> +# Slightly modified
> +{ lib, newScope, wp4nixDirectory }:
> +
> +let packages = self:
> +  let
> +    generatedJson = {
> +      plugins = builtins.fromJSON (builtins.readFile "${wp4nixDirectory}/plugins.json");

This probably is IFD. how can I fix that? Pass all of these separately?
