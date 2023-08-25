From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services/prometheus/exporters: add mysqld
Date: Fri, 25 Aug 2023 19:17:56 +0000
Message-ID: <242365.rc1306066355@nixpkgs.nixlore.dev>
In-Reply-To: <242365.rc1305983218@nixpkgs.nixlore.dev>
References: <242365@nixpkgs.nixlore.dev> <242365.rc1305983218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242365#discussion_r1306066355
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix b/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix
> @@ -0,0 +1,60 @@
> [...]
> +        "--web.listen-address=${cfg.listenAddress}:${toString cfg.port}"
> +        "--web.telemetry-path=${cfg.telemetryPath}"
> +        (optionalString (cfg.configFile != null) ''--config.my-cnf=''${CREDENTIALS_DIRECTORY}/config'')
> +        (escapeShellArgs cfg.extraFlags)
> +      ];
> +      RestrictAddressFamilies = [
> +        # The exporter can be configured to talk to a local mysql server via a unix socket.
> +        "AF_UNIX"

This will get merged with this line by the module system:

https://github.com/NixOS/nixpkgs/blob/94d494b2f667a9c910582e1ba9648babd63550bf/nixos/modules/services/monitoring/prometheus/exporters.nix#L218

The postgres exporter does the same thing
