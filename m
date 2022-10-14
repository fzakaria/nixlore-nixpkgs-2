From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Fri, 14 Oct 2022 18:48:56 +0000
Message-ID: <191768.rc996044504@nixpkgs.nixlore.dev>
In-Reply-To: <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.patch.9f963f36e521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r996044504
X-GitHub-Login: Ma27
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

We should make it clear that it's possible to use the filesystem-provider, I'm afraid that folks will otherwise wrongly assume that you have to place this secret into the store.
