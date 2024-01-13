From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libretranslate: init
Date: Sat, 13 Jan 2024 11:47:21 +0000
Message-ID: <243050.rc1451469559@nixpkgs.nixlore.dev>
In-Reply-To: <243050.rc1441139197@nixpkgs.nixlore.dev>
References: <243050@nixpkgs.nixlore.dev> <243050.rc1441139197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243050#discussion_r1451469559
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
> @@ -0,0 +1,197 @@
> [...]
> +          ${cfg.package}/bin/libretranslate \
> +            '--host' '${cfg.host}' \
> +            '--port' '${toString cfg.port}' \
> +            ${lib.optionalString cfg.enableApiKeys "'--api-keys'"} \
> +            ${lib.optionalString cfg.disableWebUI "'--disable-web-ui'"} \
> +            ${lib.optionalString cfg.updateModels "'--update-models'"} \
> +            ${lib.optionalString (cfg.threads != null) "'--threads' '${toString cfg.threads}'"} \
> +            ${lib.cli.toGNUCommandLineShell { } cfg.extraArgs}

Fixed.
