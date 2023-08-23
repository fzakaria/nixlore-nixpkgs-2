From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Wed, 23 Aug 2023 09:08:15 +0000
Message-ID: <249502.rc1302720537@nixpkgs.nixlore.dev>
In-Reply-To: <249502.patch.8b5b7def9153@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev> <249502.patch.8b5b7def9153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#discussion_r1302720537
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -111,58 +448,38 @@ in
> [...]
> +              (_: auth: nameValuePair auth.id auth.tokenFile))));
> +        tokenMappings = pkgs.writeText "token_mappings.json" (builtins.toJSON tokenPaths);
> +      in mkIf cfg.provision.enable ''
>          if ! test -e "$STATE_DIRECTORY/influxd.bolt"; then
>            touch "$STATE_DIRECTORY/.first_startup"
> +        else
> +          # Manipulate provisioned api tokens if necessary
> +          ${getExe pkgs.influxdb2-token-manipulator} "$STATE_DIRECTORY/influxd.bolt" ${tokenMappings}

Do we have other options than directly modifying the database?
