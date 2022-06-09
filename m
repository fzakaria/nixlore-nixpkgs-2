From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 08:23:53 +0000
Message-ID: <176998.rc893216253@nixpkgs.nixlore.dev>
In-Reply-To: <176998.patch.29ce14389a8c@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev> <176998.patch.29ce14389a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998#discussion_r893216253
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/generate.sh b/pkgs/development/compilers/purescript/purescript/generate.sh
> @@ -0,0 +1,15 @@
> [...]
> +cabal2nix cabal://bower-json-1.0.0.1 > generated/bower-json.nix
> +cabal2nix cabal://language-javascript-0.7.0.0 > generated/language-javascript.nix
> +cabal2nix https://hackage.haskell.org/package/lens-4.19.2/revision/6.cabal > generated/lens.nix
> +cabal2nix cabal://memory-0.15.0 > generated/memory.nix
> +cabal2nix cabal://semialign-1.1.0.1 > generated/semialign.nix
> +cabal2nix cabal://vector-0.12.3.1 > generated/vector.nix
> +cabal2nix cabal://witherable-0.4.1 > generated/witherable.nix
> +cabal2nix --revision v0.15.2 https://github.com/purescript/purescript > generated/purescript.nix

It'd be nice if we could generate this file automatically as well.

One question I had though about this.  Are you sure that the versions of the Haskell packages in the package set produced with these overrides is identical to the package set you get when building with `stack` in the PureScript repo?  Are there no transitive dependencies that also need to be overridden?  How did you confirm this?  Do you have some script or something?  Or did you do it by hand?

If you did it by hand, it seems like it would be quite annoying to have to do it every time there is a new version of PureScript released.
