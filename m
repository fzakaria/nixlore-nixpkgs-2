From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: allow to specify haproxy package
Date: Tue, 01 Aug 2023 20:45:36 +0000
Message-ID: <246181.rc1281135520@nixpkgs.nixlore.dev>
In-Reply-To: <246181.patch.90da2c122347@nixpkgs.nixlore.dev>
References: <246181@nixpkgs.nixlore.dev> <246181.patch.90da2c122347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246181#discussion_r1281135520
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/haproxy.nix b/nixos/modules/services/networking/haproxy.nix
> @@ -26,6 +26,13 @@ with lib;
> [...]
>  
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.haproxy;
> +        defaultText = literalExpression "pkgs.haproxy";
> +        description = lib.mdDoc "HAProxy package to use.";
> +      };
> +

Use `mkPackageOptionMD` like in https://github.com/NixOS/nixpkgs/pull/237824/files#diff-54db11ee9dbd51466b032f18228d1ddc8da76ada6fb2306ccffb7e7b8cfc4f8dR14
