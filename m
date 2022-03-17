From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules: add more options to qtile
Date: Thu, 17 Mar 2022 15:55:25 +0000
Message-ID: <161087.rc829215931@nixpkgs.nixlore.dev>
In-Reply-To: <161087.patch.787953866e0b@nixpkgs.nixlore.dev>
References: <161087@nixpkgs.nixlore.dev> <161087.patch.787953866e0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161087#discussion_r829215931
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
> @@ -1,25 +1,59 @@
> [...]
> +    services.xserver.windowManager.qtile = {
> +      enable = mkEnableOption "qtile";
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.qtile;
> +        defaultText = literalExpression "pkgs.qtile";
> +        example = literalExpression "pkgs.unstable.qtile";

I would remove this, only makes sense on stable.
```suggestion
```
