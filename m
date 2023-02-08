From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin4-desktopmode: init at 6.19, pgadmin4: simplify tests
Date: Wed, 08 Feb 2023 00:53:28 +0000
Message-ID: <215110.rc1099494131@nixpkgs.nixlore.dev>
In-Reply-To: <215110.r1288299640@nixpkgs.nixlore.dev>
References: <215110@nixpkgs.nixlore.dev> <215110.r1288299640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215110#discussion_r1099494131
X-GitHub-Login: NickCao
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

Not sure if this check is necessary/working (it fails to cover scenarios like `nix run`)
