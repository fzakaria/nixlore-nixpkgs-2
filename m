From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iay: add module; iay: add myself as a maintainer
Date: Mon, 26 Dec 2022 11:49:03 +0000
Message-ID: <207797.rc1057207711@nixpkgs.nixlore.dev>
In-Reply-To: <207797.patch.93224c214eb3@nixpkgs.nixlore.dev>
References: <207797@nixpkgs.nixlore.dev> <207797.patch.93224c214eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207797#discussion_r1057207711
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/iay.nix b/nixos/modules/programs/iay.nix
> @@ -0,0 +1,38 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.programs.iay;
> +
> +in {
> +  options.programs.iay = {
> +    enable = mkEnableOption (lib.mdDoc "the Starship shell prompt");

1. Starship???
2. Use the new constructions:
```suggestion
    enable = mkEnableOption (mdDoc "iay");
    package = mkPackageOption pkgs "iay" {};
```
