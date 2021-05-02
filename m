From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sun, 02 May 2021 09:35:55 +0000
Message-ID: <119132.rc624663903@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc619955711@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc619955711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r624663903
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,358 @@
> [...]
> +                    '';
> +                    description = ''
> +                      The email for the Reply-To: header in emails
> +                    '';
> +                  };
> +                };
> +
> +                "Mobilizon.Storage.Repo" = {

I had a look at the doc.
https://www.postgresql.org/docs/current/auth-pg-hba-conf.html
trust is unconditional. peer is the one that checks that the user with the same name exists.

Maybe we should add something somewhere in the docs for setting up the database? Not sure if it belongs here, but there is basically no documentation for setting up postgres with nix.
