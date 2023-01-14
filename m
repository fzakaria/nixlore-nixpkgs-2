From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: plugins and themes as attrs
Date: Sat, 14 Jan 2023 12:03:13 +0000
Message-ID: <210686.rc1070256404@nixpkgs.nixlore.dev>
In-Reply-To: <210686.rc1070255996@nixpkgs.nixlore.dev>
References: <210686@nixpkgs.nixlore.dev> <210686.rc1070255996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210686#discussion_r1070256404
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

my thought was that this would intentionally be a breaking change introduced in `23.05`, so that we do not need to maintain a bodge like #210689 or your suggestion in perpetuity; but I am amenable to any solution that resolves my core issue.
