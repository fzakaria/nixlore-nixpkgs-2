From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Thu, 23 Jul 2026 18:24:44 +0000
Message-ID: <225601.rc3640428570@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3640428570
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
> [...]
> +    {
> +      enable = lib.mkEnableOption "`i2pd` (I2P network router)";
> +      package = lib.mkOption {
> +        type = types.package;
> +        default = pkgs.i2pd;
> +        defaultText = lib.literalExpression "pkgs.i2pd";
> +        description = "i2pd package to use";
> +      };

```suggestion
      package = lib.mkPackageOption pkgs "i2pd" { };
```
