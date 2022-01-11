From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Tue, 11 Jan 2022 15:44:59 +0000
Message-ID: <154046.rc782275190@nixpkgs.nixlore.dev>
In-Reply-To: <154046.rc781429119@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev> <154046.rc781429119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#discussion_r782275190
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/cabal-paths.patch b/pkgs/development/compilers/ghc/cabal-paths.patch
> @@ -0,0 +1,40 @@
> [...]
> + import System.FilePath ( pathSeparator )
> ++import Data.List ( isPrefixOf )
> +
> + -- ------------------------------------------------------------
> + -- * Building Paths_<pkg>.hs
> +@@ -82,8 +83,8 @@ generatePathsModule pkg_descr lbi clbi =
> +         pragmas++
> +         "module " ++ prettyShow paths_modulename ++ " (\n"++

I had the patch in the works but I delayed as I was ironing out a few other issues.  Sorry!  Agreed that I should really omit the functions.  I've now done that and created a module warning string that lists the functions that have been removed by the build system.
