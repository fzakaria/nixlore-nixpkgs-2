From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskell-updates] ghc: Backport compact unwind support
Date: Fri, 01 Apr 2022 11:43:33 +0000
Message-ID: <166571.rc840505210@nixpkgs.nixlore.dev>
In-Reply-To: <166571@nixpkgs.nixlore.dev>
References: <166571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166571#discussion_r840505210
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/inline-c-cpp-fcompact-unwind.patch b/pkgs/development/haskell-modules/patches/inline-c-cpp-fcompact-unwind.patch
> @@ -0,0 +1,13 @@
> +--- a/inline-c-cpp.cabal
> ++++ b/inline-c-cpp.cabal
> +@@ -47,6 +47,10 @@ common cxx-opts
> +     ghc-options:
> +       -optcxx-std=c++11
> +       -optcxx-Wall
> ++
> ++    if os(darwin)

I think it's simpler to just add an `appendConfigureFlags [ "--ghc-option=-fcompact-unwind" ]` to `configuration-darwin.nix`?

This could be upstreamed, but with a lower bound on GHC 9.2.2 as it stands of course.
