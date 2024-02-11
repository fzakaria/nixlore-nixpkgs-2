From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rss-bridge: add config option
Date: Sun, 11 Feb 2024 23:06:23 +0000
Message-ID: <223148.rc1485684258@nixpkgs.nixlore.dev>
In-Reply-To: <223148.patch.84f41005203d@nixpkgs.nixlore.dev>
References: <223148@nixpkgs.nixlore.dev> <223148.patch.84f41005203d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223148#discussion_r1485684258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
> @@ -94,8 +106,7 @@ in
>        };
>      };
>      systemd.tmpfiles.rules = [
> -      "d '${cfg.dataDir}/cache' 0750 ${cfg.user} ${cfg.group} - -"
> -      (mkIf (cfg.whitelist != []) "L+ ${cfg.dataDir}/whitelist.txt - - - - ${whitelist}")
> +      "d '${configAttr.FileCache.path}' 0750 ${cfg.user} ${cfg.group} - -"

Can we switch this to the new tmpfiles syntax?
