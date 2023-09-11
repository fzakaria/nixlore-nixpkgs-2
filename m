From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Mon, 11 Sep 2023 08:13:06 +0000
Message-ID: <241973.rc1321158834@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320741801@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320741801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1321158834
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

Done.
