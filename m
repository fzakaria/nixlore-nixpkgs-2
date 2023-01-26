From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Thu, 26 Jan 2023 13:27:00 +0000
Message-ID: <212282.c1405006673@nixpkgs.nixlore.dev>
In-Reply-To: <212282@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#issuecomment-1405006673
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should take a step back and deliberate if a package set is the best option? In what situations do we actually need it?

If we have a lookup table lang2nix tools can use, that would work, too, *and* that generated expressions would be more overrideable. What bugs me right now that `cabal2nix` would with this solution generate an expression taking `defaultPkgConfigPackages` as an input for `zlib`. This is very annoying to override, not easy to introspect and assymetrical, since as soon as `pkg-config` would not be used  (instead, e.g. `extra-libraries`), `zlib` would appear in the argument list again.
