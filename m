From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cgit: init
Date: Wed, 08 Feb 2023 14:28:14 +0000
Message-ID: <167319.rc1100214798@nixpkgs.nixlore.dev>
In-Reply-To: <167319.rc1092994629@nixpkgs.nixlore.dev>
References: <167319@nixpkgs.nixlore.dev> <167319.rc1092994629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167319#discussion_r1100214798
X-GitHub-Login: schnusch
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

I added it in <https://github.com/NixOS/nixpkgs/pull/167319#event-8398250015>, because the doc wouldn't build. 9da5f12ecffa60f7a4712516177ede318b608f0d of #208407 added that.
