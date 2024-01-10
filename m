From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] youtrack: 2022.3.65371 -> 2023.3.23390
Date: Wed, 10 Jan 2024 22:29:32 +0000
Message-ID: <254214.rc1448060255@nixpkgs.nixlore.dev>
In-Reply-To: <254214.rc1447443757@nixpkgs.nixlore.dev>
References: <254214@nixpkgs.nixlore.dev> <254214.rc1447443757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254214#discussion_r1448060255
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/youtrack.nix b/nixos/modules/services/web-apps/youtrack.nix
> @@ -1,131 +1,178 @@
> [...]
> +            mkdir -p ${cfg.statePath}/2022_3
> +            mv ${cfg.statePath}/teamsysdata ${cfg.statePath}/2022_3
> +            mv ${cfg.statePath}/.youtrack ${cfg.statePath}/2022_3
> +          fi
> +          mkdir -p ${cfg.statePath}/{backups,conf,data,logs,temp}
> +        '' + lib.optionalString (lib.versionAtLeast package.version "2023.1") ''
> +          ${package}/bin/youtrack configure -J-Ddisable.configuration.wizard.on.upgrade=true
> +          ${package}/bin/youtrack configure --listen-port=${toString cfg.port} ${lib.concatStringsSep " " (lib.mapAttrsToList (name: value: "--${name}=${toString value}") cfg.settings )}

Just looked at what `youtrack configure` does exactly. When using environment parameters, it sets the value all over the `/conf` directory:
```
[root@nixpkgs:/var/lib/youtrack/conf]# rg listen-port
youtrack/service-config.properties
88:bundle.listen-port=8099

internal/services/adminService/service-config.properties
70:bundle.listen-port=8099

hub/service-config.properties
61:bundle.listen-port=8099

internal/bundle.properties
12:listen-port=8099

internal/services/startingPage/service-config.properties
66:bundle.listen-port=8099

internal/services/bundleProcess/service-config.properties
67:bundle.listen-port=8099

internal/services/configurationWizard/service-config.properties
55:jetbrains.bundle.listen-port.default=8099

internal/services/bundleBackend/service-config.properties
66:bundle.listen-port=8099
``` 

but for jvm options, it just sets them in `/conf/youtrack.jvmoptions`. And this file can probably be stored in the nix store.
```
[root@nixpkgs:/var/lib/youtrack/conf]# rg default.page
youtrack.jvmoptions
65:-Djetbrains.youtrack.default.page=/agiles/157-0/current
```
