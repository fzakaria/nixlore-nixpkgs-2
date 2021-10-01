From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Fri, 01 Oct 2021 14:37:26 +0000
Message-ID: <119638.rc720303879@nixpkgs.nixlore.dev>
In-Reply-To: <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r720303879
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -79,6 +80,59 @@ in {
>        default = "/var/lib/nextcloud";
>        description = "Storage path of nextcloud.";
>      };
> +    datadir = mkOption {
> +      type = types.nullOr types.str;
> +      default = null;

It would be slightly more elegant to set this to `cfg.home` by default, then you can get rid of the `if/else` at the top.

However, please do so by declaring `defaultText` in the option and `datadir = mkOptionDefault cfg.home` in the config-block. That way one doesn't have to rebuild the manual if this option gets changed.
