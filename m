From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Mon, 23 Feb 2026 21:04:43 +0000
Message-ID: <222407.r3843536173@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#pullrequestreview-3843536173
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All references to the pkgsBuildBuild erlang need to be updated to access the same major version as the non-build erlang. This is done in a couple places (elixir/erlang generic) but not all. Otherwise the default erlang version will be used for build, which could be newer than the runtime erlang and thus cause problems.

I tried to find my branch from a few months ago that tried to tackle this, but I've apparently lost it. One option would be to compute the build erlang once in `pkgs/development/beam-modules/default.nix` and it'll be in scope for all the children.

> Compiled BEAM Code, NIF Libraries, and Drivers - Compiled code can be loaded on at least two subsequent releases. To achive the highest possible performance for Erlang code, ensure it is compiled using the same release as the one it will be deployed on.
>
> Loading on previous releases is not supported.

https://www.erlang.org/doc/system/misc.html?#compatibility

e.g. right now:
```nix
nix-repl> beam27Packages.rebar3.buildPhase
"HOME=. /nix/store/g0a7iivxzs1yifgiay4bmiy9v1qb3m9s-erlang-28.3.1/bin/escript bootstrap\n"
```
