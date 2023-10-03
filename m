From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: support clang-based stdenv
Date: Tue, 03 Oct 2023 13:34:51 +0000
Message-ID: <257950.rc1344118297@nixpkgs.nixlore.dev>
In-Reply-To: <257950.rc1344091403@nixpkgs.nixlore.dev>
References: <257950@nixpkgs.nixlore.dev> <257950.rc1344091403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257950#discussion_r1344118297
X-GitHub-Login: RaitoBezarius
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

I think I prefer to only add it to `rustc` for now, I do not plan to see this for all the Rust builds, neither.
I need to check where are with `cc-rs` version for `rustc` and the PR I mentioned above so we can see a future where we remove this.
