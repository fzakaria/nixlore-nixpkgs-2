From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: plugins and themes as attrs
Date: Sat, 21 Jan 2023 07:55:07 +0000
Message-ID: <210686.rc1083259240@nixpkgs.nixlore.dev>
In-Reply-To: <210686.rc1070255996@nixpkgs.nixlore.dev>
References: <210686@nixpkgs.nixlore.dev> <210686.rc1070255996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210686#discussion_r1083259240
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -106,62 +106,36 @@ let
>          };
>  
>          plugins = mkOption {
> -          type = types.listOf types.path;
> -          default = [];
> +          type = types.attrsOf types.path;
> +          default = {};

before applying anything I would like some consensus and an applyable suggestion, as I am quite new to the nixos module typesystem; happy to take whatever approach you all deem reasonable for implementing the breaking change. (also let me know how/what can be backported, since it seems like @ncfavier's suggestion is permissible for 22.11.)
