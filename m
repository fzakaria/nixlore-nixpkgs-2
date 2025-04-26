From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Sat, 26 Apr 2025 10:05:32 +0000
Message-ID: <245155.rc2061249830@nixpkgs.nixlore.dev>
In-Reply-To: <245155.rc2030135346@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.rc2030135346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r2061249830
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

> I'm very much in favor of keeping dbpassFile, dropping it feels like a step back.

I agree on that

> That said it looks like I've actually missed cfg.secretFile entirely in my LoadCredential bringup (probably because it overlaps with cfg.config.objectstore.s3.secretFile 🙃), so the state of that isn't ideal as a whole currently.

Heh, me too. Would you be up for adding this as well to the LoadCredential code @networkException ? :) 

@onny do you think it'd be feasible to leave out `dbpass` and add `dbpassFile` somewhere (maybe even in settings, or in something like `services.nextcloud.secrets` - so that we'd have `services.nextcloud.secrets.dbpassFile`).
The latter only makes sense though if we do this for _all_ secrets.
