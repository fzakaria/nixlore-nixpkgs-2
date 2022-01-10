From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Mon, 10 Jan 2022 18:06:54 +0000
Message-ID: <154046.rc781427664@nixpkgs.nixlore.dev>
In-Reply-To: <154046.patch.b0dcd7fa3437@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev> <154046.patch.b0dcd7fa3437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#discussion_r781427664
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/cabal-paths.patch b/pkgs/development/compilers/ghc/cabal-paths.patch
> @@ -0,0 +1,40 @@
> [...]
> + -- * Building Paths_<pkg>.hs
> +@@ -82,8 +83,8 @@ generatePathsModule pkg_descr lbi clbi =
> +         pragmas++
> +         "module " ++ prettyShow paths_modulename ++ " (\n"++
> +         "    version,\n"++
> +-        "    getBinDir, getLibDir, getDynLibDir, getDataDir, getLibexecDir,\n"++
> +-        "    getDataFileName, getSysconfDir\n"++
> ++        nixShouldEmitPaths ("    getBinDir, getLibDir, getDynLibDir, getDataDir, getLibexecDir,\n"++

This is a too agressive approach, since it breaks the use of data files with a separate bin output completely. This can work if the data files are installed to a separate output.

Ideally we would check for every path individually whether to emit the relevant bindings using the following condition: Emit if bindir is below prefix or this path is not below prefix.

E.g.:

* libdir etc. wouldn't be emitted if we have a separate bindir because it is below prefix
* e. g. datadir would be emitted if it is in a separate output and we have a separate bindir, but not if it is below prefix (which usually means we don't use the data dir at all)
* if bindir is below prefix, emit everything (like now)
