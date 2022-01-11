From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Tue, 11 Jan 2022 15:45:36 +0000
Message-ID: <154046.rc782275887@nixpkgs.nixlore.dev>
In-Reply-To: <154046.rc781427664@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev> <154046.rc781427664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#discussion_r782275887
X-GitHub-Login: hexagonal-sun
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

Okay, I've pushed up a new version that should have implemented this.  It feels a bit hack-y and it's not the most beautiful Haskell but it works!
