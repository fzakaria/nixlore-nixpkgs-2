From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mergeEqualOption: Add support for comparing packages
Date: Sat, 25 Mar 2023 11:36:37 +0000
Message-ID: <222753.c1483801534@nixpkgs.nixlore.dev>
In-Reply-To: <222753@nixpkgs.nixlore.dev>
References: <222753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222753#issuecomment-1483801534
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some quotes from the matrix chat:

> **raitobezarius**> they are both the same mkDefault
> **pennae**> they're both the same priority, thus the conflict. set it explicitly (no mkDefault) once and the error will go away
> **hexa**> ideally conflicting priority with same value wouldn't lead to an error 😕
> **raitobezarius**> I would have expected we would check for equality
> **pennae**> i think that kind of check is only implemented for one string type
> **raitobezarius**> seems harmless to extend for types.package? equality between derivation is supposed to be sound in a sound Nix implementation
> **pennae**> ah, no, mergeEqualOption is run on many types. package just isn't among them
> **raitobezarius**> oh easy fix then :>
> pennae> it seems deliberate
> raitobezarius> is there a rationale somewhere? I don't see any comment
> pennae> possibly in the git log, but we haven't found anything yet
> raitobezarius> except if we decided that string with contexts cannot be compared
> pennae> that would be a reason in general (since package accepts more than just derivations), but actual derivations should be comparable without invoking context
> raitobezarius> attr with __toString have a == that uses __toString to compare. I think every element of the package list can be compared. but I might be wrong. Better bring this to NAT team
> pennae> nix-repl> { __toString = a: b: "a"; } == { __toString = a: b: "a"; } 
> false
> doesn't look like it?
> raitobezarius> argh
> pennae> no it's fine. func equality is false in nix. afawr attrsets are always compared element by element, so anything with functions will compare unequal to most anything else
> raitobezarius> nix-repl> f = a: b: "a"
> nix-repl> g = a: b: "a"
> nix-repl> f == g
> false
> infinisil> there's a problem with equality comparison on packages: It recurses into all the attributes. This means that e.g. (just tried it out) pkgs.firefox == pkgs.firefox takes like a couple seconds to evaluate
> Alyssa Ross> Doesn't it just compare drvPath?
> pennae> yes, but also
> nix-repl> f = a: 0 
> nix-repl> f == f
> false
> nix-repl> { f = f; } == { f = f; }
> true
> raitobezarius> https://cs.tvl.fyi/depot/-/blob/tvix/eval/src/value/mod.rs?L422-457 is my goto code I guess
> Alyssa Ross> I guess you need to look at all the attributes to know the drvPath
> infinisil> That's some weird Nix legacy, not related to package comparison I don't think :)
> pennae> yes, but it has to be considered too :(
> infinisil> But yes, was gonna say, you can implement a package-specific equality comparison based on .drvPath (and maybe outputName?), and then use that for types.package, I don't immediately see anything problematic with that.
> pennae> should probably include outPath too just for some extra insurance
> infinisil> Maybe outPath itself would be enough, since it's essentially the combination of drvPath and outputName
> pennae> and can't be merged over without breaking everything
> infinisil> Of course, this then means that you wouldn't compare the actual attributes, which might be considered somewhat wrong (e.g. pkgs.hello.overrideAttrs (old: { meta = null; }) would be equal to pkgs.hello, because the outPath isn't changed
> raitobezarius> (it seems like evaluating drvPath is as slow as evaluating the direct thing no?). I'm trying in the nix repl and restarting it from scratch for every variant, but n={1,2}
> infinisil> raitobezarius: drvPath doesn't need to recurse into all the attributes, and it needs to be evaluated anyways at some point
> raitobezarius> that seems ~fine?
> pennae> that won't really matter for an option merge at least. approximately fine yes, but if a module grabs something from passthru and we happen to merge the override that doesn't have the thing we can be in trouble. probably rare and thus approximately fine, but not perfectly fine. that may be best served with an actual uniquePackage type though
> infinisil>Hmm, you could strip it to a very minimal package that contains the bare minimum to be considered a package, then consumers of types.package couldn't rely on e.g. meta. But of course you might actually want that :)
> pennae> considering that package will accept any store path the argument may be academic anyway and stripping would be better just to enforce that the type isn't misused?
> infinisil> raitobezarius: Oh actually, seems like I'm mistaken: https://github.com/NixOS/nix/blob/fbc296e00fa05703ea08f9ec478a3cfe11abf3e2/src/libexpr/eval.cc#L2299-L2300 . Looks like Nix should have a fast equality check on derivations 🤔 So it might be fine?
> raitobezarius> I linked the same code above in Rust :P
> infinisil> Ah nice!
> raitobezarius> But that's true for derivations only, I suppose for other stuff, the situation is as you said (recursing into all attrs)
