From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Wed, 27 Sep 2023 22:44:05 +0000
Message-ID: <254813.rc1339301543@nixpkgs.nixlore.dev>
In-Reply-To: <254813.rc1339296684@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.rc1339296684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1339301543
X-GitHub-Login: lorenzleutgeb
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

I removed this just yesterday. Please see: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1337548680

For a little more context, please see: https://github.com/rosenpass/rosenpass/blob/b997238f428a0fd2276da8014e9e8c7ee66d711c/src/config.rs#L49-L59

If `extra_params` is not given, then the whole `Option<WireGuard>` will be `None`.
