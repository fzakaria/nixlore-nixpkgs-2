From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: support clang-based stdenv
Date: Tue, 03 Oct 2023 13:17:04 +0000
Message-ID: <257950.rc1344091403@nixpkgs.nixlore.dev>
In-Reply-To: <257950.patch.6783b22c9e88@nixpkgs.nixlore.dev>
References: <257950@nixpkgs.nixlore.dev> <257950.patch.6783b22c9e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257950#discussion_r1344091403
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -66,15 +66,18 @@ in stdenv.mkDerivation rec {
> [...]
> -    ccForTarget  = "${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}cc";
> -    cxxForTarget = "${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}c++";
> +    ccForBuild  = ccPrefixForStdenv pkgsBuildBuild.targetPackages.stdenv;
> +    cxxForBuild  = cxxPrefixForStdenv pkgsBuildBuild.targetPackages.stdenv;
> +    ccForHost  = ccPrefixForStdenv pkgsBuildHost.targetPackages.stdenv;
> +    cxxForHost  = cxxPrefixForStdenv pkgsBuildHost.targetPackages.stdenv;
> +    ccForTarget  = ccPrefixForStdenv pkgsBuildTarget.targetPackages.stdenv;
> +    cxxForTarget  = cxxPrefixForStdenv pkgsBuildTarget.targetPackages.stdenv;

Why are we changing this only for the rustc build?  We set the environment variables for CC for all Cargo builds.
