From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cabal-paths patch for ghc 9.2.x
Date: Fri, 17 Feb 2023 20:20:51 +0000
Message-ID: <216857.rc1110318972@nixpkgs.nixlore.dev>
In-Reply-To: <216857.r1304152171@nixpkgs.nixlore.dev>
References: <216857@nixpkgs.nixlore.dev> <216857.r1304152171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216857#discussion_r1110318972
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/cabal-paths-9.2.x.patch b/pkgs/development/compilers/ghc/cabal-paths-9.2.x.patch
> @@ -0,0 +1,278 @@
> [...]
> ++    dirs = [ (flat_libdir, "LibDir")
> ++           , (flat_dynlibdir, "DynLibDir")
> ++           , (flat_datadir, "DataDir")
> ++           , (flat_libexecdir, "LibexecDir")
> ++           , (flat_sysconfdir, "SysconfDir") ];
> ++    shouldEmitPath p
> ++      | (splitPath flat_prefix) `isPrefixOf` (splitPath flat_bindir) = True
> ++      | (splitPath flat_prefix) `isPrefixOf` (splitPath p) = False

@sternenseemann Continuing the review from the last PR, what do you think is the proper fix here? I can't work out why splitPath was included originally (I copied this from the existing cabal-paths.patch file), but I imagine the correct code would be one of the following:
```suggestion
+      | flat_prefix `isPrefixOf` flat_bindir = True
+      | flat_prefix `isPrefixOf` p = False
```
```suggestion
+      | [flat_prefix] `isPrefixOf` (splitPath flat_bindir) = True
+      | [flat_prefix] `isPrefixOf` (splitPath p) = False
```
