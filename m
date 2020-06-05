From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Clean-up for some packages in `haskell-modules/configuration-common.nix`.
Date: Fri, 05 Jun 2020 13:37:30 +0000
Message-ID: <89513.rc435926133@nixpkgs.nixlore.dev>
In-Reply-To: <89513.rc435642022@nixpkgs.nixlore.dev>
References: <89513@nixpkgs.nixlore.dev> <89513.rc435642022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89513#discussion_r435926133
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -219,16 +219,7 @@ self: super: {
> [...]
> -  #   This is due to hnix currently having an upper bound of <0.5 on deriving-compat, works just fine with our current version 0.5.1 though
> -  # Does not support recent versions of "these".
> -  # https://github.com/haskell-nix/hnix/issues/514
> -  hnix =
> -    generateOptparseApplicativeCompletion "hnix" (
> -      dontCheck (doJailbreak (super.hnix.override { these = self.these_0_7_6; }))
> -    );
> +  hnix = dontCheck (super.hnix);

> And btw, maybe would add that gen*Optparse*Completion plainly does not work - it falls the build.

I tried 

```diff
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8409ff2778e..72f6d951ada 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -219,7 +219,7 @@ self: super: {
   # 2020-06-05: HACK: `generateOptparseApplicativeCompletion` does not work,
   # build fails - option disabled
   # 2020-06-05: HACK: does not passes own build suite - `dontCheck`
-  hnix = dontCheck (super.hnix);
+  hnix = generateOptparseApplicativeCompletion "hnix" (dontCheck (super.hnix));
 
   # Fails for non-obvious reasons while attempting to use doctest.
   search = dontCheck super.search;
```

and it appears to build.

What sort of error did you get when you tried this?
