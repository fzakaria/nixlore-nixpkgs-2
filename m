From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add option to influence override strategies in systemd units
Date: Sat, 22 Oct 2022 11:20:31 +0000
Message-ID: <186314.rc1002444840@nixpkgs.nixlore.dev>
In-Reply-To: <186314.rc999949470@nixpkgs.nixlore.dev>
References: <186314@nixpkgs.nixlore.dev> <186314.rc999949470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186314#discussion_r1002444840
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -48,6 +48,18 @@ in rec {
> [...]
> +    representation = mkOption {
> +      default = "auto";
> +      type = types.enum [ "auto" "drop-in" ];
> +      description = lib.mdDoc ''
> +        Defines how unit configuration is represented for systemd:
> +        `auto` creates a unit file when no unit file is available
> +        otherwise a drop-in.
> +        `drop-in` creates a drop-in file named `overrides.conf`.

Good point, I added an example
