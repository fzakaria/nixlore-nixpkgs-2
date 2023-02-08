From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin4-desktopmode: init at 6.19, pgadmin4: simplify tests
Date: Wed, 08 Feb 2023 16:22:54 +0000
Message-ID: <215110.rc1100380284@nixpkgs.nixlore.dev>
In-Reply-To: <215110.rc1099494131@nixpkgs.nixlore.dev>
References: <215110@nixpkgs.nixlore.dev> <215110.rc1099494131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215110#discussion_r1100380284
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
> @@ -111,6 +111,8 @@ in
>    };
>  
>    config = mkIf (cfg.enable) {
> +    warnings = lib.optional (builtins.any (x: x == pkgs.pgadmin4-desktopmode) config.environment.systemPackages)
> +      ''pgadmin4 NixOS module conflicts with pgadmin4-desktopmode, since they share a common config file in /etc/pgadmin'';

@NickCao @SuperSandro2000 I added a patch, which will catch a `PermissionError` when `pgadmin4-desktopmode` tries to read the system config. 
With it, both apps get along fine, but it will issue a warning so users are aware of it.
