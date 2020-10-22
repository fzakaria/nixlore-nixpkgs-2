From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Thu, 22 Oct 2020 10:43:23 +0000
Message-ID: <96511.rc510061358@nixpkgs.nixlore.dev>
In-Reply-To: <96511.rc478772265@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.rc478772265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r510061358
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/rtl_433.nix b/nixos/modules/services/monitoring/prometheus/exporters/rtl_433.nix
> @@ -0,0 +1,84 @@
> +{ config, lib, pkgs, options }:
> +
> +with lib;

for future reference (but not relevant for this pr):
instead of using `with lib;` to pull everything from `lib` in scope or specifying `lib.` everywhere, one can also pull in only the needed defintions as follows:
```nix
{ lib, ... }:
let
  inherit (lib)
    mkOption
    # ... more stuff from lib
    types;
in
{
  options.example-module-option = mkOption {
    type = types.bool;
    # ...
  };
  # ...
}
```
