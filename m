From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Mon, 14 Feb 2022 19:38:44 +0000
Message-ID: <158605.rc806178306@nixpkgs.nixlore.dev>
In-Reply-To: <158605.rc802305528@nixpkgs.nixlore.dev>
References: <158605@nixpkgs.nixlore.dev> <158605.rc802305528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605#discussion_r806178306
X-GitHub-Login: mweinelt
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

As you found out yourself secret handling gets complicated when there is no deep-merging between multiple configuration files.

Again, I don't believe this is a regression and not every requirement should be crammed into this PR. Instead we should do incremental steps to tackle these things.
