From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvis-erlang: init at 1.0.1
Date: Wed, 07 Jul 2021 21:03:19 +0000
Message-ID: <129347.rc665704603@nixpkgs.nixlore.dev>
In-Reply-To: <129347.rc664163340@nixpkgs.nixlore.dev>
References: <129347@nixpkgs.nixlore.dev> <129347.rc664163340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129347#discussion_r665704603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/elvis-erlang/default.nix b/pkgs/development/beam-modules/elvis-erlang/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +        git
> +        nix-prefetch-git
> +        nix
> +        gnutar
> +        gzip
> +        (rebar3WithPlugins { globalPlugins = [ rebar3-nix ]; })
> +      ]
> +    }

> has the additional advantage that any updates which remove any of the updateScript's dependencies will cause an eval error (since with the nix-shell approach they would just be included as strings, unless I misunderstood the idea of course)

Don't worry about that. Everything except rebar3WithPlugins is used by hundreds or thousands of packages and a removal of it will always leave an alias behind.

Also when not using nix-shell doing an update on a state with many rebuilds is impossible without rebuilding half the world.
