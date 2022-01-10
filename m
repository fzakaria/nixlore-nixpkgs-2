From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc8107: fix seperate bin outputs on aarch64-darwin
Date: Mon, 10 Jan 2022 18:09:01 +0000
Message-ID: <154046.rc781429119@nixpkgs.nixlore.dev>
In-Reply-To: <154046.patch.b0dcd7fa3437@nixpkgs.nixlore.dev>
References: <154046@nixpkgs.nixlore.dev> <154046.patch.b0dcd7fa3437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154046#discussion_r781429119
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

A big concern is that the error messages relating to this will be *super* confusing. Sure enough, it won't fail if what you are doing is okay, but if you try run into a case that is problematic it'll be quite confusing.

Sadly there doesn't seem to be a pragma for removed exports, so maybe adding a `WARNING` to the module is the best we can do? This will be quite spammy though.
