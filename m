From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reorg Nixpkgs --- rip off bandaid approach
Date: Thu, 12 May 2022 07:28:58 +0000
Message-ID: <172008.c1124629719@nixpkgs.nixlore.dev>
In-Reply-To: <172008@nixpkgs.nixlore.dev>
References: <172008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172008#issuecomment-1124629719
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek Looks nice. Some questions.

 - What do you mean with "scopes"?
 - What will `using` be responsible for?
 - How are the per package default arguments declared?


-----

Doesn't seem like a bad idea to start listing requirements. I'll make a start.

Must have:

 - Packages can declare which (variants of) dependencies that want to inject into their generic parameters
 - Cross compilation keeps working
 - Dependencies are memoized (multiple uses of the same derivation cause only one evaluation of the package function)
 - Package sets can be customized without forking Nixpkgs
 - A transition path: sufficient compatibility with existing Nixpkgs patterns, back and forth
 - ...

Nice to have (maybe):

 - Other packages / package sets can be introspected while constructing the overrides
    - borrowing other packages' choices of dependencies: `nix.inputs.boehmgc` (not entirely unlike input propagation, but at the eval level, and precise)
    - omitting packages from a package set based on a condition, previously: `self: super: optionalAttrs super.stdenv.isLinux { ..... }`)
 - ...
