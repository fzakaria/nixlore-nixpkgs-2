From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Thu, 30 Sep 2021 16:42:53 +0000
Message-ID: <119638.rc719584150@nixpkgs.nixlore.dev>
In-Reply-To: <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev> <119638.patch.3498c5ff3c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#discussion_r719584150
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -548,31 +558,37 @@ in {
> [...]
>              fi
>  
>              ${occ}/bin/nextcloud-occ upgrade
>  
>              ${occ}/bin/nextcloud-occ config:system:delete trusted_domains
> +
> +            ${optionalString (cfg.extraAppsEnable && cfg.extraApps != { }) ''
> +                # Try to enable apps (don't fail when one of them cannot be enabled , eg. due to incompatible version)

Hm, i'm not sure this is a good default behavior: i have NixOS tests for my infrastructure and i would prefer to get a systemd failure when an app is not compatible.

We could actually ensure app are compatible with the nextcloud version at build time by reading the `appinfo/info.xml` application file! (it's out of the scope of this PR:))
