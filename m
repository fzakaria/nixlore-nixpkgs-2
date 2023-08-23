From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Wed, 23 Aug 2023 09:49:12 +0000
Message-ID: <249502.rc1302770724@nixpkgs.nixlore.dev>
In-Reply-To: <249502.rc1302720537@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev> <249502.rc1302720537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#discussion_r1302770724
X-GitHub-Login: oddlama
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

No, unfortunately this is the only way. There is no API allowing for declarative tokens except for the initial admin token (where we already use it).
