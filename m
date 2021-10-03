From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Sun, 03 Oct 2021 02:34:46 +0000
Message-ID: <139604.rc720757398@nixpkgs.nixlore.dev>
In-Reply-To: <139604.rc720168051@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev> <139604.rc720168051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#discussion_r720757398
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -304,6 +304,113 @@ in {
> [...]
> +            type = types.nullOr types.port;
> +            default = null;
> +            description = ''
> +              Required for some non-Amazon implementations.
> +            '';
> +          };
> +          useSsl = mkOption {
> +            type = types.nullOr types.bool;

Sure, it's not documented anywhere but [judging by the src](https://github.com/nextcloud/server/blob/e2116e2fb226890341c548e3f7d79c0ac63c1b06/lib/private/Files/ObjectStore/S3ConnectionTrait.php#L83) it looks like SSL is enabled by default.
