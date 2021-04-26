From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 26 Apr 2021 12:27:46 +0000
Message-ID: <119132.rc620248014@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc619955711@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc619955711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r620248014
X-GitHub-Login: minijackson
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

I feel like there's also a big disadvantage in using environment files in nixos, it's that it doesn't compose well between multiple services.

For example, if I were to ask the user for the location of an environment file where it has a DB_URL variable, this value is really hard to read from the point of view of other services.

If I have a service that backs up Postgres databases, I would want to configure it to point it to whatever Mobilizon is using. With environment files, I'd have to include it, parse the variable at run time (hoping that there is no collisions), etc.

With RFC42-style configuration, I can just use `config.services.mobilizon.":mobilizon"."Mobilizon.Storage.Repo"` and do what I want at evaluation time, without any need of parsing.

I think using environment files for secrets is fine though, as you rarely need to compose services on secrets.
