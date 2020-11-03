From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promtail: Add a promtail module
Date: Tue, 03 Nov 2020 09:51:01 +0000
Message-ID: <102541.rc516540423@nixpkgs.nixlore.dev>
In-Reply-To: <102541.patch.54217cac698f@nixpkgs.nixlore.dev>
References: <102541@nixpkgs.nixlore.dev> <102541.patch.54217cac698f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102541#discussion_r516540423
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/promtail.nix b/nixos/modules/services/logging/promtail.nix
> @@ -0,0 +1,95 @@
> +{ config, lib, pkgs, ... }: with lib;
> +let
> +  cfg = config.services.promtail;
> +
> +  prettyJSON = conf: pkgs.runCommand "promtail-config.json" {} ''
> +    echo '${builtins.toJSON conf}' | ${pkgs.jq}/bin/jq 'del(._module)' > $out
> +  '';

```suggestion
  prettyJSON = conf: pkgs.runCommandLocal "promtail-config.json" {} ''
    echo '${builtins.toJSON conf}' | ${pkgs.buildPackages.jq}/bin/jq 'del(._module)' > $out
  '';
```
