From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Fri, 18 Aug 2023 09:24:53 +0000
Message-ID: <249502.rc1298226076@nixpkgs.nixlore.dev>
In-Reply-To: <249502.rc1297885179@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev> <249502.rc1297885179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#discussion_r1298226076
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -3,18 +3,133 @@
> [...]
>      ;
>  
>    format = pkgs.formats.json { };
>    cfg = config.services.influxdb2;
>    configFile = format.generate "config.json" cfg.settings;
> +
> +  # A helper utility to allow provisioning tokens with deterministic secrets
> +  tokenManipulator = pkgs.buildGoModule rec {

True, I should probably load a json file instead of baking the configuration in.
