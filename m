From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Mon, 24 Oct 2022 14:20:19 +0000
Message-ID: <191768.rc1003375298@nixpkgs.nixlore.dev>
In-Reply-To: <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1003375298
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -296,76 +204,85 @@ let
> [...]
>        };
>      };
>    };
>  in {
> +  imports = [
> +    (mkRenamedOptionModule [ "services" "grafana" "protocol" ] [ "services" "grafana" "settings" "server" "protocol" ])
> +    (mkRenamedOptionModule [ "services" "grafana" "addr" ] [ "services" "grafana" "settings" "server" "http_addr" ])
> +    (mkRenamedOptionModule [ "services" "grafana" "port" ] [ "services" "grafana" "settings" "server" "http_port" ])

I've just noticed that this warning also triggers for me in a config which doesn't seem to reference services.grafana.port itself anywhere.

The warning also shows up in `nix-build nixos/tests/grafana/basic.nix` among with a few others (incl. the one I made another comment thread about):

```
$ nix-build grafana/basic.nix
trace: Obsolete option `services.grafana.port' is used. It was renamed to `services.grafana.settings.server.http_port'.
trace: warning: The option `services.grafana.analytics.reporting.enable' defined in `makeTest parameters' has been renamed to `services.grafana.settings.analytics.reporting_enabled'.
trace: warning: The option `services.grafana.security.adminPassword' defined in `makeTest parameters' has been renamed to `services.grafana.settings.security.admin_password'.
trace: warning: The option `services.grafana.security.adminUser' defined in `makeTest parameters' has been renamed to `services.grafana.settings.security.admin_user'.
trace: warning: The option `services.grafana.domain' defined in `makeTest parameters' has been renamed to `services.grafana.settings.server.domain'.
trace: warning: The option `services.grafana.addr' defined in `makeTest parameters' has been renamed to `services.grafana.settings.server.http_addr'.
trace: warning: Grafana passwords will be stored as plaintext in the Nix store! Use file provider instead.
trace: warning: Provisioning Grafana datasources with options has been deprecated.
Use `services.grafana.provision.datasources.settings` or
`services.grafana.provision.datasources.path` instead.

trace: warning: Provisioning Grafana dashboards with options has been deprecated.
Use `services.grafana.provision.dashboards.settings` or
`services.grafana.provision.dashboards.path` instead.

trace: Obsolete option `services.grafana.port' is used. It was renamed to `services.grafana.settings.server.http_port'.
```
