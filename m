From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskell-updates] ghc: Backport compact unwind support
Date: Fri, 01 Apr 2022 15:00:02 +0000
Message-ID: <166571.rc840673449@nixpkgs.nixlore.dev>
In-Reply-To: <166571.rc840505210@nixpkgs.nixlore.dev>
References: <166571@nixpkgs.nixlore.dev> <166571.rc840505210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166571#discussion_r840673449
X-GitHub-Login: roberth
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

I've linked the upstream `inline-c-cpp` pr in comments (https://github.com/fpco/inline-c/pull/131).

The overrides are now all in the version-specific files because each one has a different context, which was hard to understand in a single comment.
