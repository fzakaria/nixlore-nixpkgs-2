From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 11 May 2021 21:55:24 +0000
Message-ID: <121555.c839207874@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-839207874
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @happysalada `buildRebar3` [moves the built artifacts](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/development/beam-modules/build-rebar3.nix#L77) into `lib/erlang/lib`. Maybe `buildMix` should do the same, since AFAIK once compiled, elixir packages are no different from erlang ones.

Moving `.beam` files (and other files) into `$out/lib/erlang/lib/{ebin,private,include,...}` is a convention which has been chosen (arbitrary) in Nixpkgs for BEAM packages, so that if they depend one on another, the dependent's build rule can find `.beam` files of all dependencies. I think `buildMix` should put files into the same location as `buildRebar3` does (we can change the location if we see a reason for it).
