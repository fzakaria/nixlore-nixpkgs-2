From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Tue, 05 Oct 2021 06:58:05 +0000
Message-ID: <139604.rc721942350@nixpkgs.nixlore.dev>
In-Reply-To: <139604.patch.c5d08ebee180@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev> <139604.patch.c5d08ebee180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#discussion_r721942350
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -479,14 +563,29 @@ in {
>          nextcloud-setup = let
>            c = cfg.config;
>            writePhpArrary = a: "[${concatMapStringsSep "," (val: ''"${toString val}"'') a}]";
> +          requiresReadSecretFunction = c.dbpassFile != null || c.objectstore.s3.enable;
> +          objectstoreConfig = let s3 = c.objectstore.s3; in optionalString s3.enable '''objectstore' => [

PHP doesn't really care about indentation and this is not only weird to read, but also highly ambiguous because `'''` inside a multi-line string is actually `''` in the evaluated result.
