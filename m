From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Sat, 02 Oct 2021 03:46:40 +0000
Message-ID: <139604.rc720620594@nixpkgs.nixlore.dev>
In-Reply-To: <139604.rc720170085@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev> <139604.rc720170085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#discussion_r720620594
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -375,13 +482,16 @@ in {
> [...]
>          }
>          { assertion = versionOlder cfg.package.version "21" -> cfg.config.defaultPhoneRegion == null;
>            message = "The `defaultPhoneRegion'-setting is only supported for Nextcloud >=21!";
>          }
> +        { assertion = acfg.objectstore == null
> +            || (lists.count (v: v.enable) (attrsets.attrValues acfg.objectstore)) == 1;
> +          message = "If using objectstore class as primary storage exactly one class can be enabled.";
> +        }

This check will become useful in the case that options are added for the other nextcloud-supported classes of object storage as mentioned above, as according to the nextcloud docs a user should only be allowed to select a single object storage class to use as primary storage.
