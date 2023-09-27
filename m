From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Wed, 27 Sep 2023 22:37:07 +0000
Message-ID: <254813.rc1339296684@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1339296684
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,212 @@
> [...]
> +                  # e.g. `cfg.settings.peers`). Here, we just specialize on `cfg.settings.peers`,
> +                  # and this may break unexpectedly whenever a `null` value is contained
> +                  # in a list in `cfg.settings`, other than `cfg.settings.peers`.
> +                  peersWithoutNulls = map filterNonNull cfg.settings.peers;
> +                  # NOTE: This works around a bug/feature in Rosenpass.
> +                  # It will ignore peers that do not have `extra_params`, and an empty
> +                  # list will prevent ignoring.
> +                  peersWithExtraParams = map (peer: peer // { extra_params = peer.extra_params or []; }) peersWithoutNulls;

Since `peer` is a freeform submodule, I think you could define an `extra_params` option with a default value for the same effect. (It's okay as-is too.)
