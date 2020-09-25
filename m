From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: re-enable `nixpkgs` option
Date: Fri, 25 Sep 2020 13:25:10 +0000
Message-ID: <98655.rc494985178@nixpkgs.nixlore.dev>
In-Reply-To: <98655.patch.64ec8409f98b@nixpkgs.nixlore.dev>
References: <98655@nixpkgs.nixlore.dev> <98655.patch.64ec8409f98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98655#discussion_r494985178
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -528,10 +529,12 @@ in
>  
>              pkgs = mkOption {
>                type = types.nullOr types.attrs;
> -              default = null;
> -              example = literalExample "pkgs";
> +              default = pkgs;

Any reason you changed the default here? Isn't `null` the better default as this means that by default, overlays in existing configs from 20.03 still apply?
