From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sat, 15 Oct 2022 16:09:47 +0000
Message-ID: <191768.rc996324628@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc996043537@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc996043537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r996324628
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -301,71 +189,74 @@ let
> [...]
> +    (mkRenamedOptionModule [ "services" "grafana" "auth" "azuread" "allowedGroups" ] [ "services" "grafana" "settings" "auth" "azuread" "allowed_groups" ])
> +    (mkRenamedOptionModule [ "services" "grafana" "auth" "google" "enable" ] [ "services" "grafana" "settings" "auth" "google" "enable" ])
> +    (mkRenamedOptionModule [ "services" "grafana" "auth" "google" "allowSignUp" ] [ "services" "grafana" "settings" "auth" "google" "allow_sign_up" ])
> +    (mkRenamedOptionModule [ "services" "grafana" "auth" "google" "clientId" ] [ "services" "grafana" "settings" "auth" "google" "client_id" ])
> +    (mkRenamedOptionModule [ "services" "grafana" "analytics" "reporting" "enable" ] [ "services" "grafana" "settings" "analytics" "reporting_enabled" ])
> +
> +    (mkRemovedOptionModule [ "services" "grafana" "database" "passwordFile" ] ''
> +      This option was deprecated. Please look at the documentation for 'services.grafana.settings.database.password' instead.

Good point.
Actually, I think we can preserve backwards compatibility here. We can assert if both `services.grafana.database.passwordFile` and `services.grafana.settings.database.password` are set, and if the former is the only one that's set, we can actually set `services.grafana.settings.database.password` and throw a deprecation warning.
I'm not sure if that's worth the effort. Do you think that would be good? My intutive answer is "when it comes to passwords, fail outright, user should know the new format explicitly".
