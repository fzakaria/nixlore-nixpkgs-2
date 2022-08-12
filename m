From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writefreely: refactor, nixos/writefreely: init
Date: Fri, 12 Aug 2022 02:40:18 +0000
Message-ID: <185738.rc944073045@nixpkgs.nixlore.dev>
In-Reply-To: <185738.patch.dd5bc77a32be@nixpkgs.nixlore.dev>
References: <185738@nixpkgs.nixlore.dev> <185738.patch.dd5bc77a32be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185738#discussion_r944073045
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
> @@ -0,0 +1,118 @@
> [...]
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.writefreely;
> +      defaultText = literalExpression "pkgs.writefreely";
> +      description = lib.mdDoc ''
> +        Overridable attribute of the WriteFreely package to use.
> +      '';
> +    };

maybe `mkPackageOption` would be even better here. completely forgot that existed.
