From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: refactor assertions for missing listener resources
Date: Wed, 20 Sep 2023 13:48:53 +0000
Message-ID: <256289.rc1331666155@nixpkgs.nixlore.dev>
In-Reply-To: <256289.rc1331555116@nixpkgs.nixlore.dev>
References: <256289@nixpkgs.nixlore.dev> <256289.rc1331555116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256289#discussion_r1331666155
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -969,13 +975,13 @@ in {
> [...]
> +                  && listenerSupportsResource "replication" listener
>                    && (lib.any (bind: bind == main.host || bind == "0.0.0.0" || bind == "::") listener.bind_addresses)
>                )
>                null
>                cfg.settings.listeners;
>            in
> -          hasWorkers -> (listener != null);
> +          hasWorkers -> (cfg.settings.instance_map?main && listener != null);

Fixed.
