From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 18:49:32 +0000
Message-ID: <241973.rc1320844801@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320741801@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320741801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320844801
X-GitHub-Login: Ma27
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

I'm fine with that considering that (1) I'd consider it the de-facto standard now considering the docs and (2) it's for internal communication only and we'd need to revise more stuff in this module anyways if we'd ever try to implement multi-machine worker setups (and I'm not sure I want that as long as there's no official documentation on it).

So, please mention port 9093 in e.g. the option's description and we're good.
