From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Wed, 09 Feb 2022 20:54:48 +0000
Message-ID: <158605.rc803079637@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc802305528@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc802305528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r803079637
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-synapse.nix b/nixos/tests/matrix-synapse.nix
> @@ -48,22 +48,23 @@ in {
> [...]
> +        settings = {
> +          database = {
> +            name = "psycopg2";
> +            args.password = "synapse";
> +          };
> +          tls_certificate_path = "${cert}";
> +          tls_private_key_path = "${key}";
> +          registration_shared_secret = registrationSharedSecret;

On second toughts though, It's probably better to have file option since these secrets are *shared* with other services such a coturn. coturn for instance has a `static-auth-secret-file` option for it.
