From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Mon, 20 Mar 2023 20:57:13 +0000
Message-ID: <221318.rc1142669568@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1142656916@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1142656916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1142669568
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

I wasn't aware you could configure it like that. From https://github.com/matrix-org/matrix-synapse-ldap3/ it looks like `modules` is they way to go.

And looks like the described way is the legacy way to setting this up. https://github.com/matrix-org/synapse/blob/a5fb382a29991c8eafcb8c54cdd8c7aab260c237/synapse/handlers/auth.py#L1858

Reminds me of their awesome configuration hygiene I already complained about during the last module rewrite.
