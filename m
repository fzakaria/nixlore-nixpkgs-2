From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-lib: Create flipped version of haskell-lib
Date: Sat, 17 Oct 2020 10:20:24 +0000
Message-ID: <100732.c710794898@nixpkgs.nixlore.dev>
In-Reply-To: <100732@nixpkgs.nixlore.dev>
References: <100732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100732#issuecomment-710794898
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe if someone showed me some real examples of code that would be much prettier with this I would be more enthusiastic.

@maralorn Here's the first example which came to mind: https://github.com/expipiplus1/vulkan/blob/9e3229904c170d1e92c80e574dc610e97e36c1c9/examples/default.nix#L29-L31, but I've bumped into this enough times that it became worth the 30 minutes writing the generation script :)

The irritation here is that one has to read this expression inside out (or outside in) because the `addExtraLibrary` at the beginning is associated with `pkgs.vulkan-headers` at the end.

It's not like this is impossible to read, but it is a bit of an irritation.

> On the other hand I think the haskell.lib is already a very crowded place and this are a lot lines of code.

>somewhat concerned about maintaining two similar apis.

Could certainly be made more compact by having something like `unflipped // { appendPatch = x: drv: unflipped.appendPatch drv x; ... }` (so only specifying the attributes which need flipping, rather than duplicating everything as in this PR currently). On the other hand, it's not hard to generate totally automatically.

>  if we had the `$` or the `.` operators from Haskell in nix

Yes please! I suggest `∘` to avoid stepping on the existing uses of `.`.

A more sensible midway point might be to include a function in `lib.list`, `foldEndo :: [a -> a] -> a -> a` (named after Haskell's `appEndo .: foldMap Endo`) (Could be made more loosely typed (obv. with a more appropriate name) given nix's lack of static typing); so the above example could be: 

```nix
vulkan-utils = foldEndo [
  (addExtraLibrary pkgs.vulkan-headers)
  doHaddock
  disableLibraryProfiling
] (self.callCabal2nix "" ../utils { });
```

Of course I think this is nicest

```nix
vulkan-utils = (addExtraLibrary pkgs.vulkan-headers) ∘ doHaddock
  ∘ disableLibraryProfiling $ self.callCabal2nix "" ../utils { };
```
