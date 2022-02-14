From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 14 Feb 2022 18:48:38 +0000
Message-ID: <158605.rc806141669@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc802305528@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc802305528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r806141669
X-GitHub-Login: D4ndellion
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

I agree that it'd be really nice to have specifically the turn secrets be a nix-handled secret magic file script thing.
