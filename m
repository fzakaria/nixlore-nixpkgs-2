From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Mon, 11 Mar 2024 18:48:46 +0000
Message-ID: <219942.rc1520270997@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1520270997
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
> @@ -0,0 +1,231 @@
> [...]
> +            path = [ "${serviceOptions.jdk}" ];
> +            script =
> +              let
> +                cfgFile = fileName: properties: pkgs.writeTextDir fileName
> +                  (concatStringsSep "\n" (mapAttrsToList (n: v: "${n}=${toString v}") properties));
> +                commonConfigFile = cfgFile "common.runtime.properties" cfg.commonConfig;
> +                configFile = cfgFile "runtime.properties" (serviceOptions.config // serviceOptions.internalConfig);
> +                extraClassPath = concatStringsSep "" (map (path: ":" + path) cfg.extraClassPaths);

`concatStringsSep ""` is the same as `concatStrings`
