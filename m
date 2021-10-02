From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Sat, 02 Oct 2021 03:42:58 +0000
Message-ID: <139604.rc720620277@nixpkgs.nixlore.dev>
In-Reply-To: <139604.rc720168818@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev> <139604.rc720168818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#discussion_r720620277
X-GitHub-Login: mitchmindtree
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

The reason why most config is behind `objectstore.s3.*` and not directly behind `objectstore.*` is because nextcloud supports multiple classes of object storage, each with its own set of unique configuration parameters. According to [their docs](https://docs.nextcloud.com/server/latest/admin_manual/configuration_files/primary_storage.html) nextcloud currently supports using S3, Openstack Swift V2 and V3 classes of object storage as primary storage. The current structure allows to avoid breaking downstream configurations when someone inevitably decides to add support for Openstack Swift or some other future object storage class that nextcloud might support.

W.r.t. using `nullOr`, I was unsure if you could have a submodule default to `{}` in the case that it has non-default options! I'm happy to remove the `nullOr` indirection and use `{}` as a default instead, it would certainly clean things up a little, though I must admit it's a bit strange to me that nix allows having a submodule type instance that is missing fields that have no defaults. I guess a submodule is just an attrset under the hood though.
