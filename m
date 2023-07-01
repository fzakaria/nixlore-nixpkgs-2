From: "talbergs" <talbergs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove the `dontUnpack` flag from `mkDerivation` and make `src` optional.
Date: Sat, 01 Jul 2023 21:37:01 +0000
Message-ID: <240940.c1616145040@nixpkgs.nixlore.dev>
In-Reply-To: <240940@nixpkgs.nixlore.dev>
References: <240940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240940#issuecomment-1616145040
X-GitHub-Login: talbergs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for getting back to me.

After looking at `pkgs/stdenv/generic/setup.sh`#`unpackPhase()` I now see that there is no actual user facing API, it's all a low level implementation with a set of exposed "knobs". Missing this basic anti-corruption layer may become a maintenance burden - as described in this ticket this already does yield ambiguous behavior (`src` not **actually** being mandatory).

> You may have a point that not specifying `src` or `srcs` should maybe disable the unpack phase instead of causing an error, although that's probably also debatable (at least I don't think either behaviour causes "unneeded cognitive load").

In my case I was just echoing the script contents in `installPhase`, i.e. `echo "ls /tmp" > $out/bin/tmpls`. Here I do not need `src`. For this to work user has to know about build phases and about toggling them.

> in nixpkgs you'll find lots of packages whose `src` is a simple file that does not require unpacking.

Can it be achieved to run an "empty" `unpackPhase` that would just "fall through" in cases where `src` file is already not an archive?
