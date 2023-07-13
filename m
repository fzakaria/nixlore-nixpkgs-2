From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Thu, 13 Jul 2023 13:54:32 +0000
Message-ID: <243050.rc1262599162@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1261032406@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1261032406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1262599162
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,203 @@
> [...]
> +            ${lib.optionalString cfg.disableWebUI "--disable-web-ui"} \
> +            ${lib.optionalString cfg.updateModels "--update-models"} \
> +            ${lib.optionalString (cfg.threads != null) "--threads ${toString cfg.threads}"} \
> +            ${lib.concatStringsSep " " cfg.extraArgs}
> +        '';
> +        WorkingDirectory = cfg.dataDir;
> +        # User and group
> +        User = cfg.user;

I prefer to use the default option of adding an individual user. Allows to specify a user that is already in system, if necessary.
