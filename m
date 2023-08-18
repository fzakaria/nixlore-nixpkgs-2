From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Fri, 18 Aug 2023 01:00:55 +0000
Message-ID: <249502.rc1297885179@nixpkgs.nixlore.dev>
In-Reply-To: <249502.patch.8b5b7def9153@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev> <249502.patch.8b5b7def9153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#discussion_r1297885179
X-GitHub-Login: NickCao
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

This should be a separate package not to be inlined in the module.
