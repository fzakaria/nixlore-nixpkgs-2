From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cabal-paths patch for ghc 9.2.x
Date: Sun, 19 Feb 2023 22:26:18 +0000
Message-ID: <216857.rc1111333507@nixpkgs.nixlore.dev>
In-Reply-To: <216857.rc1110318972@nixpkgs.nixlore.dev>
References: <216857@nixpkgs.nixlore.dev> <216857.rc1110318972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216857#discussion_r1111333507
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

Resolved this with a variation on the top patch, which gets rid of splitPath entirely.
