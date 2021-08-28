From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overridden haskellPackages.callPackage passes a haskellPackages that doesn't contain the added packages
Date: Sat, 28 Aug 2021 05:55:54 +0000
Message-ID: <135046.c907576456@nixpkgs.nixlore.dev>
In-Reply-To: <135046@nixpkgs.nixlore.dev>
References: <135046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135046#issuecomment-907576456
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are you using this for exactly? Possibly just adding an haskellPackages = self; attribute to haskellPackages could be an effictive workaround, but I'm not a 100% sold yet.

I have several functions and derivations that use `ghc` and a bunch of libraries. I can pass them individually, but since I need all of them to come from a single `haskellPackages`, or at least have been compiled with the same `ghc` version, I thought that passing `haskellPackages` instead of all the individual derivations would be more robust.

Using an overlay sounds like a better solution, I'll try it out and see how it works. I was following the advice given here: https://haskell4nix.readthedocs.io/nixpkgs-users-guide.html#how-to-build-projects-that-depend-on-each-other

> Note that I would not recommend to use callPackage in this way: It is specifically designed to pass individual derivations which it uses to attach extra data to passed derivations (which for example means you get working cross compilation almost for free). This does not work if you are passing entire package sets, so I'd discourage it in normal cases.

This is good to know, thanks. Is there any documentation I missed for this? Reading the document that I linked above didn't gave me the impression that `callPackage` was inheriting the scope from `pkgs`. Actually, I had a pending task to figure out where `haskellPackages` was coming from in the scope :)
