From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fix pkgsMusl.rustc
Date: Sat, 13 Aug 2022 13:09:57 +0000
Message-ID: <186443.rc945147082@nixpkgs.nixlore.dev>
In-Reply-To: <186443.patch.202524ddf7e3@nixpkgs.nixlore.dev>
References: <186443@nixpkgs.nixlore.dev> <186443.patch.202524ddf7e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186443#discussion_r945147082
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -59,6 +59,7 @@ in stdenv.mkDerivation rec {
>      cxxForHost = "${pkgsBuildHost.targetPackages.stdenv.cc}/bin/${pkgsBuildHost.targetPackages.stdenv.cc.targetPrefix}c++";
>      ccForTarget  = "${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}cc";
>      cxxForTarget = "${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}c++";
> +    toFlag = x: if x then "true" else "false";

We don't need to define this function here — there's already `lib.boolToString`.
