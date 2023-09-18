From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rss-bridge: add config option
Date: Mon, 18 Sep 2023 12:31:04 +0000
Message-ID: <223148.rc1328652871@nixpkgs.nixlore.dev>
In-Reply-To: <223148.patch.84f41005203d@nixpkgs.nixlore.dev>
References: <223148@nixpkgs.nixlore.dev> <223148.patch.84f41005203d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223148#discussion_r1328652871
X-GitHub-Login: h7x4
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

Maybe you could make use of `pkgs.formats.ini` here? That would also let you be more specific with the format for the option.
```nix
# somewhere
format = pkgs.formats.ini { };

# here
configFile = pkgs.writeText "rss-bridge_config.ini" ''
<?php exit; ?>
${format.generate cfg.config}
'';
```
