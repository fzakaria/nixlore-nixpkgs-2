From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `stdenv.hostPlatform != stdenv.buildPlatform` ----> `stdenv.isCrossCompiling`
Date: Sat, 17 Jul 2021 16:16:20 +0000
Message-ID: <130349.c881921393@nixpkgs.nixlore.dev>
In-Reply-To: <130349@nixpkgs.nixlore.dev>
References: <130349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130349#issuecomment-881921393
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want this. I think people have many preconceived notions of cross compiling, it is better to be explicit. For example, for compilers we also do `target != host` checks, and then people will want a short-hand for that too, etc. etc.

For the second part, we have [`isCompatible`](https://github.com/NixOS/nixpkgs/blob/1c586291425a2e2c5683db88a829dbc419f23e45/lib/systems/parse.nix#L132-L215) to take those situations into account. But again, that is *not always* the notion one wants. For example, you can run 32-bit code on many 64-bit arches, but you cannot mix SOs between the two.

An `isCrossCompiling` that does or doesn't do the `isCompatible` thing will also create confusion in the case when it's choice is no appropriate.

Basically, `foo != bar` is short enough that clarity >>> brevity.
