From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Wed, 26 Oct 2022 17:10:16 +0000
Message-ID: <191768.rc1005961293@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc996044504@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc996044504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1005961293
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -301,71 +189,74 @@ let
> [...]
> +    (mkRenamedOptionModule [ "services" "grafana" "auth" "google" "clientId" ] [ "services" "grafana" "settings" "auth" "google" "client_id" ])
> +    (mkRenamedOptionModule [ "services" "grafana" "analytics" "reporting" "enable" ] [ "services" "grafana" "settings" "analytics" "reporting_enabled" ])
> +
> +    (mkRemovedOptionModule [ "services" "grafana" "database" "passwordFile" ] ''
> +      This option was deprecated. Please look at the documentation for 'services.grafana.settings.database.password' instead.
> +    '')
> +    (mkRemovedOptionModule [ "services" "grafana" "security" "adminPasswordFile" ] ''
> +      This option was deprecated. Please look at the documentation for 'services.grafana.settings.security.admin_password' instead.

> I think there's an issue with the way the warning is done, I have `security.admin_password = "$__file{${passwordFile}}";` and the module issues a warning about storing a secret in the nix store.

Put up a PR at #197940 that fixes it, thanks for noticing!
