From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filebeat service
Date: Wed, 03 Nov 2021 17:06:34 +0000
Message-ID: <144122.rc742157835@nixpkgs.nixlore.dev>
In-Reply-To: <144122.patch.0fde100020e6@nixpkgs.nixlore.dev>
References: <144122@nixpkgs.nixlore.dev> <144122.patch.0fde100020e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144122#discussion_r742157835
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/filebeat.nix b/nixos/modules/services/logging/filebeat.nix
> @@ -0,0 +1,74 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.filebeat;
> +
> +  filebeatYml = pkgs.writeText "filebeat.yml" ''

```suggestion
  filebeatYml = format.generate "filebeat.yaml" cfg.settings
```
