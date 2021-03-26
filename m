From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etebase-server: replace customIni with more flexible settings
Date: Fri, 26 Mar 2021 16:56:17 +0000
Message-ID: <113918.rc602450399@nixpkgs.nixlore.dev>
In-Reply-To: <113918.patch.290fcdfea8ca@nixpkgs.nixlore.dev>
References: <113918@nixpkgs.nixlore.dev> <113918.patch.290fcdfea8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113918#discussion_r602450399
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
> @@ -9,30 +9,38 @@ let
> [...]
> +      allowed_host1 = cfg.host;
> +    };
> +    database = dbConfig."${cfg.database.type}";
> +  };
>  
> -  configIni = if cfg.customIni != null then cfg.customIni else defaultConfigIni;
> +  configIni = toString (iniFmt.generate "etebase-server.ini"
> +    (recursiveUpdate defaultConfigIni cfg.extraConfig));

Instead of doing this `recursiveUpdate`, you could use [freeform modules](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules) to add supoptions to `extraConfig`/`settings` with preset default values. That would also make the default configuration more transparend to users.

I wonder if it would be possible to get rid of all top-level options of this module in favor of `settings`?
