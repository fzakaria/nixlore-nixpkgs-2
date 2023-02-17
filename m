From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Fri, 17 Feb 2023 19:02:24 +0000
Message-ID: <184041.rc1110224391@nixpkgs.nixlore.dev>
In-Reply-To: <184041.rc1072332175@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev> <184041.rc1072332175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#discussion_r1110224391
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/cabal-paths-9.2.x.patch b/pkgs/development/compilers/ghc/cabal-paths-9.2.x.patch
> @@ -0,0 +1,187 @@
> [...]
> +   where
> ++    dirs = [ (flat_libdir, "LibDir")
> ++           , (flat_dynlibdir, "DynLibDir")
> ++           , (flat_datadir, "DataDir")
> ++           , (flat_libexecdir, "LibexecDir")
> ++           , (flat_sysconfdir, "SysconfDir") ];
> ++    shouldEmitPath p
> ++      | (splitPath flat_prefix) `isPrefixOf` (splitPath flat_bindir) = True

this was copied verbatim from `cabal-paths.patch` which has the same logic. i agree it doesn't make much sense.

do you think we can compare e.g. `flat_prefix` and `flat_bindir` directly, since they are just strings? or should we still split `flat_bindir` by path separator to account for any funny paths?

```suggestion
+      | flat_prefix `isPrefixOf` flat_bindir = True
```

or

```suggestion
+      | [flat_prefix] `isPrefixOf` (splitPath flat_bindir) = True
```
