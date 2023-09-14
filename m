From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: init at 1.4.0
Date: Thu, 14 Sep 2023 10:15:32 +0000
Message-ID: <246975.c1719171265@nixpkgs.nixlore.dev>
In-Reply-To: <246975@nixpkgs.nixlore.dev>
References: <246975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246975#issuecomment-1719171265
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I'm going to say the issue may not be filed after all. After reviewing the state of Guile ecosystem, what I'm supposed to propose which is a restructuring of Guile modules similarly to Python and Lua in nixpkgs (i.e., `python38Packages..python310Packages`, `lua51Packages..luajitPackages`) but with `guile20Modules..guile30Modules` and the like. But the more I look into it, the more it becomes unnecessary.

- Much of the Guile ecosystem moved into v2 to v3 unlike some other programming language with a similar transition. Being a smaller ecosystem helps for the most part to make the transition faster, I guess.
- At the time of creating `buildGuileModule`, it is supposed to solve some problems for Guile packaging such as wrapping the binaries and setting some appropriate search paths for certain versions but much of the problems have already been solved.
- Shortly after our conversation, [Guile in nixpkgs has defaulted to Guile 3](https://github.com/NixOS/nixpkgs/pull/247013) which is one of the reasons I'm supposed to make the proposal in the first place (among other things).
- Not to mention the amount of effort for seemingly negligible benefit especially when most of the ecosystem has transitioned nicely from v2 to v3.

Much of the problems have already been addressed some time ago. You can package Guile modules just fine with `stdenv.mkDerivation` at this point. It's just me not keeping tabs on the state of Guile and its ecosystem (in nixpkgs and otherwise).

At this point, you could move on to upstreaming some of the packages from the overlay to nixpkgs. Feel free to add me as a co-maintainer to those upstreamed packages. Also be sure to ping me as well so you have an extra pair of eyes for review.

edit: I've recently pushed some changes to the [`develop` branch of the overlay](https://github.com/foo-dogsquared/nix-overlay-guix/tree/develop), you could start there if you want.
