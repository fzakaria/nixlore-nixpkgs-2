From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rss-bridge: add config option
Date: Tue, 19 Sep 2023 09:00:54 +0000
Message-ID: <223148.rc1329803249@nixpkgs.nixlore.dev>
In-Reply-To: <223148.rc1328652871@nixpkgs.nixlore.dev>
References: <223148@nixpkgs.nixlore.dev> <223148.rc1328652871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223148#discussion_r1329803249
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
> @@ -7,6 +7,11 @@ let
> 
>    whitelist = pkgs.writeText "rss-bridge_whitelist.txt"
>      (concatStringsSep "\n" cfg.whitelist);
> +
> +  configFile = pkgs.writeText "rss-bridge_config.ini" ''
> +    <?php exit; ?>
> +    ${lib.generators.toINI {} cfg.config}

AFAIK this wouldn't work, the `format.generate` expects a file name where the attributes are saved as ini. This prevents us to prepend it with the `<?php exit; ?>` clause.
On further investigation, I believe we can drop this line. It seems to be only there to prevent people from accessing it, which is impossible here, as it is not in the web root.
