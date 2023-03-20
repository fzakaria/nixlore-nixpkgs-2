From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Mon, 20 Mar 2023 21:55:37 +0000
Message-ID: <221318.rc1142714760@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1142656916@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1142656916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1142714760
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -50,6 +45,27 @@ let
> [...]
> +    ++ lib.optional (cfg.settings ? saml2_config) "saml2"
> +    ++ lib.optional (cfg.settings ? opentracing) "opentracing"
> +    ++ lib.optional (cfg.settings ? redis) "redis"
> +    ++ lib.optional (cfg.settings ? sentry) "sentry"
> +    ++ lib.optional (cfg.settings ? user_directory) "user-search"
> +    ++ lib.optional (cfg.settings.url_preview_enabled) "url-preview"
> +    ++ lib.optional (cfg.settings.database.name == "psycopg2") "postgres"
> +    ++ lib.optional (wantsModule "ldap_auth_provider.LdapAuthProviderModule") "matrix-synapse-ldap3";

I think we shouldn't expose the `matrix-synapse-ldap3` as an extra. 

1. It blurs the scope with regard to plugins and is really an outlier
2. We ideally want to run all tests, which means passing all extras into the test environment. With `matrix-synapse-ldap3` there is the problem, that it causes an infinite recursion with synapse itself.
