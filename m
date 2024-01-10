From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] youtrack: 2022.3.65371 -> 2023.3.23390
Date: Wed, 10 Jan 2024 14:56:46 +0000
Message-ID: <254214.rc1447500198@nixpkgs.nixlore.dev>
In-Reply-To: <254214.rc1447443757@nixpkgs.nixlore.dev>
References: <254214@nixpkgs.nixlore.dev> <254214.rc1447443757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254214#discussion_r1447500198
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

That is also my level of information. I'm not sure tbh how to clean the configuration? At least AFAIK there is no file that's only written to by `youtrack confiure` and not by the web ui. 
But also the configuration is the one thing that still confuses me, so happy to accept solutions :)
