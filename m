From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 08 Feb 2023 19:56:21 +0000
Message-ID: <175000.rc1100612751@nixpkgs.nixlore.dev>
In-Reply-To: <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1100612751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,221 @@
> [...]
> +        # Make sure the logging configuration for old opensearch versions is removed:
> +        rm -f "${configDir}/logging.yml"
> +        cp ${loggingConfigFile} ${configDir}/${loggingConfigFilename}
> +        mkdir -p ${configDir}/scripts
> +        cp ${cfg.package}/config/jvm.options ${configDir}/jvm.options
> +        # redirect jvm logs to the data directory
> +        mkdir -m 0700 -p ${cfg.dataDir}/logs
> +        ${pkgs.sd}/bin/sd 'logs/gc.log' '${cfg.dataDir}/logs/gc.log' ${configDir}/jvm.options \

```suggestion
        sed -e '#logs/gc.log#${cfg.dataDir}/logs/gc.log#' -i ${configDir}/jvm.options \
```
no need to draw in an extra dependency
