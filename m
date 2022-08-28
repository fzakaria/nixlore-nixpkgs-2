From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Sun, 28 Aug 2022 14:40:16 +0000
Message-ID: <135966.rc956738907@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.1b4df9de1b74@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.1b4df9de1b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r956738907
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -82,7 +82,31 @@ let
>            type = types.package;
>            default = pkgs.wordpress;
>            defaultText = literalExpression "pkgs.wordpress";
> -          description = lib.mdDoc "Which WordPress package to use.";
> +          example = literalExpression "pkgs.wordpress.override { wpPlugins = []; wpThemes = [ pkgs.wordpressPackages.themes.twentytwentyone ]; }";
> +          description = ''

TODO: migrate to lib.mdDoc (also below)
