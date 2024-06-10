From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Mon, 10 Jun 2024 08:52:51 +0000
Message-ID: <204303.c2157747469@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-2157747469
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Random suggestion - how about implementing cross via an argument in `mkDerivation`? Have an `offset` parameter denoting the current derivation's position in the (build, ..., build, build, host, host, host, ..., host) chain which determines their internal platform triplet. Then dependent `mkDerivation`s can call `overrideAttrs` on their `nativeBuildInputs` with an `offset` one less then their own, and on their `depsTargetTarget` with an `offset` one higher. Then, we no longer need to worry about `callPackage` injecting splices in all the places they're needed. As a bonus, external consumers of Nixpkgs expressions calling `mkDerivation` can participate in cross as dependencies without having to inject their own `__spliced.buildHost` and `__spliced.hostTarget`. I don't have full knowledge of the history of cross and why it is the way it is right now, so maybe there's some massive hidden downside I'm not aware of? More thunks, I guess?
