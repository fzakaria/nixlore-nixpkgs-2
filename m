From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wooting: update udev rules
Date: Wed, 05 Jul 2023 12:49:29 +0000
Message-ID: <225055.rc1253060793@nixpkgs.nixlore.dev>
In-Reply-To: <225055.patch.12ad49a130d7@nixpkgs.nixlore.dev>
References: <225055@nixpkgs.nixlore.dev> <225055.patch.12ad49a130d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225055#discussion_r1253060793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/wooting.nix b/nixos/modules/hardware/wooting.nix
> @@ -2,8 +2,15 @@
> [...]
> +  options.hardware.wooting.enable = mkOption {
> +    type = types.bool;
> +    default = false;
> +    description = lib.mdDoc ''
> +      Whether to enable support for Wooting keyboards.
> +
> +      Note that users must be in the "input" group for udev rules to apply.
> +    '';

```suggestion
  options.hardware.wooting.enable = mkEnableOption (lib.mdDoc ''support for Wooting keyboards.
    Note that users must be in the "input" group for udev rules to apply'');
```
