From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs is a mess
Date: Fri, 26 Feb 2021 17:14:46 +0000
Message-ID: <107539.c786777792@nixpkgs.nixlore.dev>
In-Reply-To: <107539@nixpkgs.nixlore.dev>
References: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-786777792
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd highly appreciate if we could get back on topic here; splitting Nixpkgs wouldn't change a thing about the inability to know whether an attr of `pkgs` is a subset, package, function or evaluable and would probably introduce an even greater mess as you wouldn't even know whether something is in the same repo or not.

> Related: #7866, #8801, #39169 (comment) (somewhat), #39561

Not really, these are the organisation of real, working packages in all-packages.nix and the Nixpkgs directory layout, not `pkgs`, the attrset visible to users.

all-packages.nix is also in dire need of a cleanup but a fix for this issue would only touch it so far as in that non-package declarations may be bundled together and/or moved to other files.

> Sounds good to me, minus the subsets attribute. Annoying bit is to keep attributes in the package set and subsets set aligned.

I'm not sure what you mean with that.

I'd like to remove the need of needing to keep anything aligned by declaring them in one single point of truth.

I.e. the only way to add a subset could be to make add an attr in subsets.nix and Nixpkgs automatically combines that attrset with all-packages to make the `pkgs` set.  
This way it'd be trivial to also export a pkgs set without subsets, just the set of subsets etc.

> Nope, the \_packages\_ are neither completely broken not experimental. They work just fine when imported into a different package subset.

I'm not sure what kind of packages you're talking about here (an example would help).

I haven't come across anything outrageous yet.

> Their inclusion in the wrong subset is kind of broken, but well, it is the simplest way to manage language ecosystems for multiple language versions.

Again, not sure which packages you're talking about but if the information on which language version a package works exists, it could be used to mark those packages as broken or even exclude them from the list entirely.

> If you think precondition violation should be done via meta.broken and not via assertions, there is another old issue 

That'd be ideal.

> (without much consensus or traction).

> even the part of your proposal that is clearly a useful uniformisation, and would need only localised changes, has somehow failed to gain traction previously. 


I don't care how many issues about (somewhat) related problems there have been and how much traction they have gotten in the past, this is an issue which still exists and has now shown first signs of needing to get fixed sooner rather than later.

> opposed to splitting in Nixpkgs what can be just filtered by an external function if the cleanups succeed

The problem is: While you may be able to filter it with an external function at some point (I was after deleting a few attrs), it's still not possible to know where you should look for more packages and where not.

This is mostly about discoverability

To get a list of working packages in Nixpkgs, you currently need to:

1. remove completely broken stuff from Nixpkgs source code
2. Filter out broken stuff with `tryEval`
3. Filter out non-derivations
4. Filter out broken/unavailable packages using meta.broken

This is what's required to get a list in just one dimension however and as we all know: Nixpkgs is a tree, not a list.

Even if we could type-check for `isAttrs && !isDerivation` and then do step 2-4 for those sets' attrs (with the big assumption that they only contain things that can be `tryEval`'d), we'd still need to know about subsets nested under derivations (e.g. `emacs.pkgs`).

Obviating the need for:

1. can trivially be done by cleaning up a bit
2. needs every package to be well-behaved and broken stuff (re)moved
3. would require every attr of `pkgs` to be a package
4. could be done by providing a set of non-broken packages ready to use but doesn't really need to at that point

The subset issue can only be solved with an authorative list of subsets and where to find them in my eyes.

> I think a classification should include some discussion of overlaps of the classes listed on equal footing.

AFAICT there is no overlap other than that some categories are more specific versions of others. I had assumed that's what you meant by "overlap".  
If not, please provide some examples because I really don't know how those could overlap.

> If it does not, well, is there any evidence it is a useful classification?

None whatsoever. If you can provide a better one; feel free. As I said, those were just some suggestions off the top of my head.

I don't actually care all that much about how they're categorised or what they're called, what I really is want a clear distinction between packages and things that aren't packages so that we can sort `pkgs` accordingly.  
Distinction between the non-package things would also be useful though.
