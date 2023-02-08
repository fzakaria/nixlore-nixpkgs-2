From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 08 Feb 2023 20:39:09 +0000
Message-ID: <175000.rc1100657021@nixpkgs.nixlore.dev>
In-Reply-To: <175000.rc1100613057@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.rc1100613057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1100657021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,221 @@
> [...]
> +        cp ${loggingConfigFile} ${configDir}/${loggingConfigFilename}
> +        mkdir -p ${configDir}/scripts
> +        cp ${cfg.package}/config/jvm.options ${configDir}/jvm.options
> +        # redirect jvm logs to the data directory
> +        mkdir -m 0700 -p ${cfg.dataDir}/logs
> +        ${pkgs.sd}/bin/sd 'logs/gc.log' '${cfg.dataDir}/logs/gc.log' ${configDir}/jvm.options \
> +
> +        if [ "$(id -u)" = 0 ]; then chown -R opensearch:opensearch ${cfg.dataDir}; fi

Is it? Do you have a reference for that?
