From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 13:15:06 +0000
Message-ID: <241973.rc1320768363@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320741801@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320741801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320768363
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -409,118 +553,31 @@ in {
> [...]
>                  } {
>                    names = [ "federation" ];
>                    compress = false;
> -                } ];
> -              } ];
> +                }];
> +              }] ++ lib.optional hasWorkers {
> +                port = 9093;

There's no real suggested default AFAIK but the worker configuration docs use 9093 in their example: https://matrix-org.github.io/synapse/latest/workers.html#shared-configuration.

If we make it an option we wouldn't be able to move `services.matrix-synapse.workers.config` one level up like you suggested above. It might make sense to document the use of 9093 in the description of `services.matrix-synapse.workers` though.

I think it's technically possible to distribute worker processes over multiple machines but there is no documentation of any kind about this that I could find. Currently, this module doesn't really support worker distribution though because there's no (easy) way to run workers without running the main process as well. I think this could be done as another PR though.
