From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation.installPhase fails without a Makefile
Date: Sun, 01 Jan 2023 20:29:08 +0000
Message-ID: <208625.c1368529263@nixpkgs.nixlore.dev>
In-Reply-To: <208625@nixpkgs.nixlore.dev>
References: <208625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208625#issuecomment-1368529263
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not consistently fail the build, check, install, and installCheck phases if there's no `Makefile` and they haven't been overridden or skipped by the derivation author? The install phase is the only one of those phases that fails while:

 - build [checks for a `Makefile`](https://github.com/NixOS/nixpkgs/blob/5a9a3353342fc2a964c58f91ef8cbb19585c3af8/pkgs/stdenv/generic/setup.sh#L1095) and [sets `foundMakefile`](https://github.com/NixOS/nixpkgs/blob/5a9a3353342fc2a964c58f91ef8cbb19585c3af8/pkgs/stdenv/generic/setup.sh#L1098)
 - build does nothing when a `Makefile` isn't found
 - check and installCheck use `foundMakefile` to fallback to doing nothing if it's not set

IMO this is inconsistent, surprising and undocumented behavior.

@tpwrules, I'm not sure what a null derivation to you is, but if it's a `mkDerivation {}` then even with a default `cp -r $src $out` in the install, it would still fail at the `unpack` phase because there's nothing to copy.

> `Make` as default is how its always been around. Quite likely if there ever would be a change (and that is not going to happen lightly) then I imagine that `Make` support would be implemented as a setup took.

@FRidh  I'm not suggesting to replace `make`. All I'm suggesting is a default fallback just like in the other phases that provide fallbacks. If the consensus is to keep the failing behavior, then I suggest that it should at least be documented that the install phase is mandatory and should either be:

 - overriden with `installPhase = '' yada yada yada'';`
 - skipped with `dontInstall = true;`
