From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Wed, 09 Feb 2022 08:21:51 +0000
Message-ID: <158605.rc802381079@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc802305528@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc802305528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r802381079
X-GitHub-Login: pennae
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

synapse has an `include` feature in its configuration, we've been using that to get secrets into synapse. it's probably a good idea to use that and have a file with all secrets generated from systemd credentials or otherwise with `jq`/`yq`. (our synapse has one secret containing a `"`, that has been a source of endless fun in the past with other deployment tools ...)
