From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services/prometheus/exporters: add mysqld
Date: Fri, 25 Aug 2023 21:55:45 +0000
Message-ID: <242365.rc1306176314@nixpkgs.nixlore.dev>
In-Reply-To: <242365.rc1305983218@nixpkgs.nixlore.dev>
References: <242365@nixpkgs.nixlore.dev> <242365.rc1305983218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242365#discussion_r1306176314
X-GitHub-Login: fpletz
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

Ah, sorry, didn't notice this will already be set. Thanks! :+1:
