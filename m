From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragnarwm: init at 1.3.1
Date: Sun, 20 Aug 2023 07:11:59 +0000
Message-ID: <247909.rc1299318312@nixpkgs.nixlore.dev>
In-Reply-To: <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
References: <247909@nixpkgs.nixlore.dev> <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247909#discussion_r1299318312
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/ragnarwm.nix b/nixos/modules/services/x11/window-managers/ragnarwm.nix
> @@ -0,0 +1,40 @@
> [...]
> +      enable = mkEnableOption (lib.mdDoc "ragnarwm");
> +      package = mkOption {
> +        type        = types.package;
> +        default     = pkgs.ragnarwm;
> +        defaultText = literalExpression "pkgs.ragnarwm";
> +        description = lib.mdDoc ''
> +          ragnar package to use.
> +        '';

1. This should be a full sentence since this doesn't use `mkEnableOption` (which prepends some text to it).
2. I feel like either this or `enable` should mention that the main way of configuring this WM comes from overriding it with your own `config`.

Manual preview:
![image](https://github.com/NixOS/nixpkgs/assets/23431373/9ed87640-a29d-4f1e-8b90-48d1cc380818)
