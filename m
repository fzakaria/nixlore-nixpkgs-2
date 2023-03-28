From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minipro: init
Date: Tue, 28 Mar 2023 20:28:27 +0000
Message-ID: <223447.rc1151119328@nixpkgs.nixlore.dev>
In-Reply-To: <223447.patch.cc46277bf587@nixpkgs.nixlore.dev>
References: <223447@nixpkgs.nixlore.dev> <223447.patch.cc46277bf587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223447#discussion_r1151119328
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/minipro.nix b/nixos/modules/programs/minipro.nix
> @@ -0,0 +1,32 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.programs.minipro;
> +in

```suggestion
let
  cfg = config.programs.minipro;
  
  inherit (lib)
    mkEnableOption
    mkOption
    mdDoc
    literalExpression
    types
    mkIf;
in
```

I don't mind changing it to explicitly `inherit` them, if that would be preferable :)

(Can also just put `lib` in front of them, not like that isn't an option either)
