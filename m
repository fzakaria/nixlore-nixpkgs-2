From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 17 Mar 2023 06:08:20 +0000
Message-ID: <219942.rc1139802383@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.4bfc173d8f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1139802383
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
> @@ -0,0 +1,210 @@
> [...]
> +                  ${lib.concatStringsSep "" (pkgs.lib.mapAttrsToList cfgLine properties)}
> +                '';
> +                commonConfigFile = cfgFile "common.runtime.properties" cfg.commonConfig;
> +                configFile = cfgFile "runtime.properties" (serviceOptions.config // serviceOptions.internalConfig);
> +                extraClassPath = lib.concatStringsSep "" (map (path: ":" + path) cfg.extraClassPaths);
> +                extraConfDir = lib.concatStringsSep "" (map (dir: ":" + dir + "/\*") cfg.extraConfDirs);
> +              in
> +              "java -Dlog4j.configurationFile=file:${cfg.log4j} -Ddruid.extensions.directory=${cfg.package}/extensions -Ddruid.extensions.hadoopDependenciesDir=${cfg.package}/hadoop-dependencies -classpath  ${commonConfigFile}:${configFile}:${cfg.package}/lib/\*${extraClassPath}${extraConfDir} ${serviceOptions.jvmArgs} org.apache.druid.cli.Main server ${name}";

[optional] break this long line down into multiple lines
