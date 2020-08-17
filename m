From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Mon, 17 Aug 2020 21:17:52 +0000
Message-ID: <94610.rc471780336@nixpkgs.nixlore.dev>
In-Reply-To: <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev> <94610.patch.db5bb4e26bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#discussion_r471780336
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -244,57 +356,156 @@ in
> [...]
> +    };
>  
> -    users.groups.openldap =
> -      { name = cfg.group;
> -        gid = config.ids.gids.openldap;
> -      };
> +    users.users = lib.optionalAttrs (cfg.user == "openldap") {
> +      openldap = { group = cfg.group; };

Should have `isSystemUser = true`
