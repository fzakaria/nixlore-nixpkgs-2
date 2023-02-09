From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Thu, 09 Feb 2023 01:06:23 +0000
Message-ID: <175000.rc1100855544@nixpkgs.nixlore.dev>
In-Reply-To: <175000.rc1100613057@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.rc1100613057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1100855544
X-GitHub-Login: SuperSandro2000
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

I might have mixed up ExecStartPre with preStart from our start script.

Also that is not right by default. I think the fact I based this knowledge on was using PermissionsStartOnly=true which is off by default. Sorry about that.
