From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Sat, 02 Oct 2021 11:33:56 +0000
Message-ID: <139604.rc720667805@nixpkgs.nixlore.dev>
In-Reply-To: <139604.rc720168818@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev> <139604.rc720168818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#discussion_r720667805
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -304,6 +304,113 @@ in {
> [...]
> +              http://bucket.hostname.domain/, but with path style
> +              enabled requests are made with
> +              http://hostname.domain/bucket instead.
> +            '';
> +          };
> +        };
> +      in mkOption {
> +        type = types.nullOr (types.submodule {

Then do `objectstore.s3.enable = mkEnableOption "...";`, please. A submodule is absolutely not needed here so far and just causes unnecessary complexity. If this really becomes necessary, we can switch to `types.attrsOf (types.submodule {})` sooner or later or implement the other obejctstore things manually if someone's willing to do that.
