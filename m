From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 11 May 2021 15:52:47 +0000
Message-ID: <121555.c838726265@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-838726265
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada `buildRebar3` [moves the built artifacts](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/development/beam-modules/build-rebar3.nix#L77) into `lib/erlang/lib`. Maybe `buildMix` should do the same, since AFAIK once compiled, elixir packages are no different from erlang ones.

@gleber The `_checkouts` behaviour seems to have changed recently (I think it was rebar3 3.14.4), there's now `_build/default/checkouts` with `ebin` and some symlinks to `src`, `priv` etc. It's a bit annoying because these symlinks get created even if they don't lead anywhere :smile:
