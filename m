From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 10:28:03 +0000
Message-ID: <241973.rc1320741801@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320741801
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

Is this a default suggested by upstream that I'm not aware of? For reasons I can't remember I used `60600` here in my ad-hoc worker setup :sweat_smile: 

I'm asking since we should document it somewhere. Because right now you'd have to look it up in the code when e.g. distributing workers to multiple machines (if possible?). Also, I've declared listeners for reasons(tm) on my own (i.e. there's a delcaration of `listeners =` in my config which discards all listeners declared in here by default) which means that I have to specify a `replication`-listener on my own and to know which port it's supposed to use I have to look into the source-code.

Alternatively we could make it an option, so one could just use e.g. `config.services.matrix-synapse.workers.replicationPort` (not sure if the naming and the idea in general is reasonable though).
