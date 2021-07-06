From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvis-erlang: init at 1.0.1
Date: Tue, 06 Jul 2021 17:48:58 +0000
Message-ID: <129347.rc664762104@nixpkgs.nixlore.dev>
In-Reply-To: <129347.rc664163340@nixpkgs.nixlore.dev>
References: <129347@nixpkgs.nixlore.dev> <129347.rc664163340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129347#discussion_r664762104
X-GitHub-Login: dlesl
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

> I think this could be simplified by using nix-shell.

Also curious about this, do you have an example of how it would work? My main concern with the #! approach is that a different version of nixpkgs would be used. In particular, `rebar3-nix` needs to be the right version.

> also tiny thing I think common-updater-scripts already includes `coreutils git nix-prefetch-git nix`

It looks like it makes them available to the scripts themselves, but not to our script, I tried it with `nix-shell --pure -p common-updater-scripts`
