From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Sun, 06 Apr 2025 12:17:22 +0000
Message-ID: <245155.rc2030135346@nixpkgs.nixlore.dev>
In-Reply-To: <245155.patch.6e4546abeeaf@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.patch.6e4546abeeaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r2030135346
X-GitHub-Login: Ma27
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

Hmm... still not so sure if I like this approach now that we have LoadCredential in place. Sure, with stuff like sops-nix you can do templating of these secret files, but it's still a little weird.

Can't we do `dbpassFile` etc. in `settings` directly and drop the key when generating the final override.config.php

cc @networkException who authored the loadcredential part for opinions.
