From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solanum: init
Date: Fri, 21 May 2021 19:29:52 +0000
Message-ID: <123828.rc637175318@nixpkgs.nixlore.dev>
In-Reply-To: <123828.patch.48c16e48aaaa@nixpkgs.nixlore.dev>
References: <123828@nixpkgs.nixlore.dev> <123828.patch.48c16e48aaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123828#discussion_r637175318
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
> @@ -0,0 +1,106 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  inherit (lib) mkEnableOption mkIf mkOption types;
> +  inherit (pkgs) solanum;
> +  cfg = config.services.solanum;
> +
> +  configFile = pkgs.writeText "solanum.conf" ''

```suggestion
  configFile = pkgs.writeText "solanum.conf" cfg.config;
```
