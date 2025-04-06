From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Sun, 06 Apr 2025 22:04:20 +0000
Message-ID: <245155.rc2030284011@nixpkgs.nixlore.dev>
In-Reply-To: <245155.rc2030135346@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.rc2030135346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r2030284011
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
> @@ -93,7 +92,8 @@ runTest (
>              {
>                "redis": {
>                  "password": "secret"
> -              }
> +              },
> +              "dbpass": "${databasePassword}"

I'm very much in favor of keeping `dbpassFile`, dropping it feels like a step back.

As you said templating secrets requires additional tooling at runtime (like sops). To me modules ideally just assume that people generate plain text password files.

One approach could be having our module generate the secret file at startup from a mapping of keys to file paths, similar to `services.forgejo.secrets`.

That said it looks like I've actually missed `cfg.secretFile` entirely in my LoadCredential bringup (probably because it overlaps with `cfg.config.objectstore.s3.secretFile` :upside_down_face:), so the state of that isn't ideal as a whole currently.
