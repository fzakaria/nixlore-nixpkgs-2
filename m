From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cgit: init
Date: Wed, 01 Feb 2023 09:53:41 +0000
Message-ID: <167319.rc1092994629@nixpkgs.nixlore.dev>
In-Reply-To: <167319.patch.45f06d9712bd@nixpkgs.nixlore.dev>
References: <167319@nixpkgs.nixlore.dev> <167319.patch.45f06d9712bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167319#discussion_r1092994629
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -0,0 +1,203 @@
> [...]
> +    services.cgit = mkOption {
> +      description = mdDoc "Configure cgit instances.";
> +      default = {};
> +      type = types.attrsOf (types.submodule ({ config, ... }: {
> +        options = {
> +          enable = mkEnableOption (mdDoc "cgit");
> +
> +          package = mkPackageOptionMD pkgs "cgit" {};

This line fails for me (`error: undefined variable 'mkPackageOptionMD'`). Am I missing something here?
