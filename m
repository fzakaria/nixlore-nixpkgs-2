From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rss-bridge: add config option
Date: Wed, 14 Feb 2024 17:45:59 +0000
Message-ID: <223148.rc1489853245@nixpkgs.nixlore.dev>
In-Reply-To: <223148.rc1485684258@nixpkgs.nixlore.dev>
References: <223148@nixpkgs.nixlore.dev> <223148.rc1485684258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223148#discussion_r1489853245
X-GitHub-Login: Mynacol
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

I didn't know about that one. Implemented in 83a7c0e72e9dacc06eaf2f111112d9017cc61d72 :)
