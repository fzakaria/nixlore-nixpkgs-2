From: "jali-clarke" <jali-clarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-pages: init at 2.1.11
Date: Mon, 30 May 2022 12:27:21 +0000
Message-ID: <174985.rc884778055@nixpkgs.nixlore.dev>
In-Reply-To: <174985.rc884743140@nixpkgs.nixlore.dev>
References: <174985@nixpkgs.nixlore.dev> <174985.rc884743140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174985#discussion_r884778055
X-GitHub-Login: jali-clarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -212,6 +212,32 @@ in lib.makeScope pkgs.newScope (self: with self; {
> [...]
> +          buildInputs = old.buildInputs ++ [ pkgs.makeWrapper ];
> +
> +          # can't use `patches = [ <patch_file> ]` with a nodePkgs derivation;
> +          # need to patch in one of the build phases instead.
> +          # see upstream issue https://github.com/dillonkearns/elm-pages/issues/305 for dealing with the read-only problem
> +          preFixup = ''
> +            patch $out/lib/node_modules/elm-pages/generator/src/codegen.js ${./packages/elm-pages-fix-read-only.patch}
> +          '';

I did try this when I started this work, but this error appears in the build logs:
```
patching sources
applying patch /nix/store/zw27jx69p2m0a5a3cy89nk2rsknh9c5r-elm-pages-fix-read-only.patch
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/generator/src/codegen.js b/generator/src/codegen.js
|index a0ef8806e..fe00ac904 100644
|--- a/generator/src/codegen.js
|+++ b/generator/src/codegen.js
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
```

Lemme poke at it a bit, will push a commit when I have `patches` working (or I give up).  I probably need to better understand `buildNodePackage`.

Of note - it should be `patches = [ ./packages/elm-pages-fix-read-only.patch ];` since `''./packages/elm-pages-fix-read-only.patch''` would only work if `packages` was in the build sandbox as a relative dir.  Using plain `./packages/elm-pages-fix-read-only.patch` adds it to the nix store where we can then refer to it
