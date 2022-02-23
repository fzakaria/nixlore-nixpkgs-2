From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Zammad
Date: Wed, 23 Feb 2022 16:59:23 +0000
Message-ID: <157693.rc813111594@nixpkgs.nixlore.dev>
In-Reply-To: <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev> <157693.patch.13e35662ccfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693#discussion_r813111594
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -0,0 +1,317 @@
> [...]
> +        };
> +
> +        host = mkOption {
> +          type = types.nullOr types.str;
> +          default = {
> +            PostgreSQL = "/run/postgresql";
> +            MySQL = "localhost";
> +          }.${cfg.database.type};

this needs a defaultText or the manual won't build
