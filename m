From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Fri, 02 Sep 2022 13:39:53 +0000
Message-ID: <188949.rc961691167@nixpkgs.nixlore.dev>
In-Reply-To: <188949@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r961691167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk/default.nix b/nixos/modules/services/mail/listmonk/default.nix
> @@ -0,0 +1,181 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +let
> +  cfg = config.services.listmonk;
> +  tomlFormat = pkgs.formats.toml {};
> +  cfgFile = tomlFormat.generate "listmonk.toml" cfg.settings;
> +  setDatabaseOption = key: value: ''UPDATE settings SET value = '${builtins.toJSON value}' WHERE key = '${key}';'';

```suggestion
  setDatabaseOption = key: value: "UPDATE settings SET value = '${builtins.toJSON value}' WHERE key = '${key}';";
```
