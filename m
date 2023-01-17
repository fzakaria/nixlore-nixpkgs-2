From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Tue, 17 Jan 2023 15:11:01 +0000
Message-ID: <184041.rc1072332175@nixpkgs.nixlore.dev>
In-Reply-To: <184041.patch.80218f1dcaa1@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev> <184041.patch.80218f1dcaa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#discussion_r1072332175
X-GitHub-Login: sternenseemann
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

Why do we split before comparing the prefix? That should not be necessary.
