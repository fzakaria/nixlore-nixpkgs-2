From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fonts: rename fonts.fonts option to fonts.packages, other cleanups
Date: Mon, 24 Jul 2023 06:38:07 +0000
Message-ID: <244332.rc1271812377@nixpkgs.nixlore.dev>
In-Reply-To: <244332.patch.83793ca89802@nixpkgs.nixlore.dev>
References: <244332@nixpkgs.nixlore.dev> <244332.patch.83793ca89802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244332#discussion_r1271812377
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/packages.nix b/nixos/modules/config/fonts/packages.nix
> @@ -0,0 +1,42 @@
> [...]
> +      packages = lib.mkOption {
> +        type = with lib.types; listOf path;
> +        default = [];
> +        example = lib.literalExpression "[ pkgs.dejavu_fonts ]";
> +        description = lib.mdDoc "List of primary font packages.";
> +      };
> +
> +      enableDefaultFonts = lib.mkOption {

Should this then become `enableDefaultPackages`? Or actually, I think `enableDefault` is even better.
