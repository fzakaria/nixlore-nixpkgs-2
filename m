From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add option to influence override strategies in systemd units
Date: Wed, 19 Oct 2022 21:27:42 +0000
Message-ID: <186314.rc999949470@nixpkgs.nixlore.dev>
In-Reply-To: <186314.patch.6d313530993c@nixpkgs.nixlore.dev>
References: <186314@nixpkgs.nixlore.dev> <186314.patch.6d313530993c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186314#discussion_r999949470
X-GitHub-Login: claes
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

Perhaps add something like 
"Use 'drop-in' for template units (units with @ in the name)" 
to make it more clear to the user when this is intended to be used?
