From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Mon, 10 Jun 2024 11:55:45 +0000
Message-ID: <204303.c2158146298@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-2158146298
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how you're imagining this to work with overrideAttrs?

We'd add `offset` to `derivationArg` in [`make-derivation.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix), which I presume is how it becomes overrideable via `overrideAttrs`. To be a bit clearer, I'm proposing we add this lever to all mkDerivation calls everywhere; the universality is what makes it useful. Semantics would remain unchanged since we're still doing the exact same platform shuffling, only in a different place. Thinking about it a little bit more, we might also need a second `offset` to accomodate the more esoteric combinations like `depsHostHost` or `depsBuildTarget`.

Edit: Nevermind, I forgot about all of the variables defined outside the `mkDerivation` call. I think I see what you were getting at now.
