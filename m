From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Wed, 04 May 2022 12:53:16 +0000
Message-ID: <171418.rc864793189@nixpkgs.nixlore.dev>
In-Reply-To: <171418.patch.078a07708a6a@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev> <171418.patch.078a07708a6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#discussion_r864793189
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -17,6 +17,7 @@
>  , isGNU ? false, isClang ? cc.isClang or false, gnugrep ? null
>  , buildPackages ? {}
>  , libcxx ? null
> +, isCompilerRT ? false

Isn't `useLLVM` the only way to get a compiler-rt `stdenv.cc` at the moment? `stdenv.hostPlatform.useLLVM or false` should also be a feasible replacement.

This disambiguator is probably useful regardless, but I'm wondering if we should be conservative about what we tack on here and if there's possibly a better system for this?
