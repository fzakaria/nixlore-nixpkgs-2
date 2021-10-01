From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Fri, 01 Oct 2021 11:34:44 +0000
Message-ID: <139604.rc720171165@nixpkgs.nixlore.dev>
In-Reply-To: <139604.patch.c5d08ebee180@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev> <139604.patch.c5d08ebee180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#discussion_r720171165
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -441,11 +551,33 @@ in {
>          nextcloud-setup = let
>            c = cfg.config;
>            writePhpArrary = a: "[${concatMapStringsSep "," (val: ''"${toString val}"'') a}]";
> +          requiresReadSecretFunction = c.dbpassFile != null
> +            || (c.objectstore != null && c.objectstore.s3.enable);
> +          objectstoreConfig = let
> +            class = if c.objectstore.s3.enable then "S3" else "";
> +            args = if c.objectstore.s3.enable then c.objectstore.s3.arguments else {};

Nix is lazily evaluated. As soon as you drop the unnecessary submodule above and work with a single `enable` option, you can use e.g. `s3.arguments` (which should default to `{}` then rather than `null`) here without this if-else. I guess the same applies to `class =`.
