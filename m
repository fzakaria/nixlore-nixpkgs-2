From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] haskellPackages: update stackage and hackage
Date: Tue, 19 Apr 2022 13:31:43 +0000
Message-ID: <168049.c1102661233@nixpkgs.nixlore.dev>
In-Reply-To: <168049@nixpkgs.nixlore.dev>
References: <168049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168049#issuecomment-1102661233
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any objections to marking the following as broken for now?

- `jl` (looks like it either needs to be updated for aeson-2, or the nix code updated to make sure it is built with aeson-1.5) @fgaz
- hasura graphql stuff @Lassulus
- hedgewars (looks like the c++ part of this is failing to build, not the Haskell part) @fpletz @kragniz

It looks like `libpulseaudio` failing to build on darwin is causing [haskellPackages.essence-of-live-coding-pulse](https://hydra.nixos.org/eval/1756575?filter=haskellPackages.essence-of-live-coding-pulse) and [haskellPackages.pulse-simple](https://hydra.nixos.org/eval/1756575?filter=haskellPackages.pulse-simple) to fail to build.  I guess it doesn't make sense to mark them as broken, since they will probably start working again as soon as `libpulseaudio` is fixed on darwin.
