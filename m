From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services/prometheus/exporters: add mysqld
Date: Thu, 20 Jul 2023 19:52:26 +0000
Message-ID: <242365.rc1269901656@nixpkgs.nixlore.dev>
In-Reply-To: <242365.rc1269854014@nixpkgs.nixlore.dev>
References: <242365@nixpkgs.nixlore.dev> <242365.rc1269854014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242365#discussion_r1269901656
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -295,6 +296,12 @@ in
>          Please specify either 'services.prometheus.exporters.mail.configuration'
>            or 'services.prometheus.exporters.mail.configFile'.
>        '';
> +    } {
> +      assertion = cfg.mysqld.runAsLocalSuperUser -> config.services.mysql.enable;
> +      message = ''
> +        The exporter is configured to run as 'services.mysql.user', but
> +          'services.mysql.enable' is set to false.

The intention behind this was that you'd very likely want to run the exporter as `DynamicUser` unless you'd like to listen on a local mysql socket, in which case it makes sense to run it under the `mysql` system user for permission reasons. If you're going to listen to a remote mysql service anyway, it makes little sense to set up the `mysql` user only for this service, and I would assume it to be a result of misconfiguration.
