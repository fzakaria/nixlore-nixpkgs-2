From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Tue, 11 Jan 2022 09:45:44 +0000
Message-ID: <154046.rc781969114@nixpkgs.nixlore.dev>
In-Reply-To: <154046.rc781429119@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev> <154046.rc781429119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#discussion_r781969114
X-GitHub-Login: sternenseemann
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

Did you forget to push? In any case I don't think that's such a good idea, since it means that it will show warnings, but still compile successfully (we can't really tick on `-Werror` for everything), leading to incorrect runtime results.
