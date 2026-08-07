From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Fri, 07 Aug 2026 19:50:18 +0000
Message-ID: <225601.rc3738383470@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc3640396144@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc3640396144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3738383470
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
> [...]
> +      enable = lib.mkEnableOption "`i2pd` (I2P network router)";
> +      package = lib.mkOption {
> +        type = types.package;
> +        default = pkgs.i2pd;
> +        defaultText = lib.literalExpression "pkgs.i2pd";
> +        description = "i2pd package to use";
> +      };
> +      gracefulShutdown = lib.mkEnableOption "" // {

This will lock you off for 10 minutes if you forget to stop the i2pd service manually before rebooting.
