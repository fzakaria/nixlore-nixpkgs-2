From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/source-types.nix: remove redundant sourceType
Date: Mon, 06 Jun 2022 08:05:32 +0000
Message-ID: <175498.c1147166811@nixpkgs.nixlore.dev>
In-Reply-To: <175498@nixpkgs.nixlore.dev>
References: <175498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175498#issuecomment-1147166811
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a package which only has some of its dependencies as binaries.

In that case, one of the package's `buildInputs` (or `nativeBuildInputs`) would have its own `meta.sourceProvenance = [ binarySomething ]`.  In your ghidra example, it is the separate `mkDerivation` that you already have for the dependencies:

https://github.com/NixOS/nixpkgs/blob/93622759d1b8ac3cf192bc1b13bb4521ece02337/pkgs/tools/security/ghidra/build.nix#L78

You can just add a one-attribute `meta = { sourceProvenance = [ binarySomething ]; }` to that `mkDerivation`.  This approach documents *which* of the build process inputs are contributing not-built-from-source software to the final result, rather than just conveying "some are, some aren't".

Note that even `fetchurl`, `fetchSourceHut`, etc all boil down to `mkDerivation` calls, so you can even tag those instead if you prefer!  Check this out:

https://github.com/NixOS/nixpkgs/blob/b016543b93f3eeecb1aeb0c300b46e33bf10f9e8/pkgs/applications/misc/hello/default.nix#L17

With `allowNonSource=false` in your config, `nix-build . -A hello` will correctly refuse to build it.

> We should perhaps amend the guidelines to state that a _missing_ or `null` `sourceProvenance` is assumed to be `[ fromSource ]`, whereas an empty list has no special meaning.

That would leave no way to express "no promises, because nobody has looked yet", which is by far the most common situation right now (and probably for the forseeable future).  I think the fact that a missing attribute means "no promises" was one of the strong points of your RFC.  I liked that a lot, I hope we keep it.

> it would probably be better to match the license-handling behaviour.

I may have mentioned this before, but `meta.license` was the result of evolution rather than design, and as a mandatory field present in every package definition it is really painful to change anything about it.  Also: `sourceProvenance` already diverges from it simply because you're allowed to omit `sourceProvenance` entirely, but `license` is mandatory.
