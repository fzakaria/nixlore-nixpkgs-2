From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Sat, 02 Oct 2021 11:34:53 +0000
Message-ID: <139604.rc720667885@nixpkgs.nixlore.dev>
In-Reply-To: <139604.rc720170085@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev> <139604.rc720170085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#discussion_r720667885
X-GitHub-Login: Ma27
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

This feels like premature optimization. As suggested above, `objectstore.s3.<option>` is good-enough for a tentative design, more things (including such an assertion) can be added later when we need it.
