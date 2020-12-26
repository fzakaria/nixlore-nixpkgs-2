From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Sat, 26 Dec 2020 21:12:24 +0000
Message-ID: <106599.c751396639@nixpkgs.nixlore.dev>
In-Reply-To: <106599@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-751396639
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the review @FRidh. I'd really like to satisfy your comments, but I don't know how :/ and the issues you present are issues present in other ecosystems so it all leads to [NixOS/rfcs#83](https://github.com/NixOS/rfcs/pull/83) ... I wonder whether it'd be too versatile to exactly imitate what's going on in `python-packages.nix`, and for sure 1 thing that I would like to at least know how to imitate is this:
> 
> How to create an attribute set like this:
> 
> ```nix
>   pkg1 = callPackage ./pkgs1.nix { };
>   pkg2 = callPackage ./pkgs2.nix { };
>   # ...
> ```
> 
> Where the `callPackage` of each expression is aware of the other attributes defined like it. Meaning that if `pkg2` depend on `pkg1` you _**don't**_ have to:
> 
> ```nix
>   pkg1 = callPackage ./pkgs1.nix { };
>   pkg2 = callPackage ./pkgs2.nix {
>     inherit pkg1;
>   };
>   # ...
> ```
> 
> (Inheritance happens automatically)
> 
> I also discussed this with @KarlJoad on [4625b75](https://github.com/NixOS/nixpkgs/commit/4625b75d5a0141107f245f5af9784fecf1c579f5) regarding #65398 (@KarlJoad - invited for discussion and for us to perhaps gain some mileage through this PR as well :)).

Personally, I am of the opinion that the shared information (through `callPackage`) should handle the most general case of a single package. If one package depends on another, then that dependency should be made explicit in the call to `callPackage` However, I imagine that can lead to inconsistencies among packages, and understand if the implicit propagation of those dependencies is the better solution.

I agree with @doronbehar on this topic that the infrastructure for an environment built around a core package is not uniform throughout nixpkgs (I was recommended to look at `python-packages` to figure out how to write `octave-packages`, but with how complex python is, `lua-packages` was easier to understand). I am not quite sure if I can give any insights beyond that for this PR.
