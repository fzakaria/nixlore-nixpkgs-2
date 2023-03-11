From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Rust sysroot
Date: Sat, 11 Mar 2023 22:35:53 +0000
Message-ID: <215408.rc1133156225@nixpkgs.nixlore.dev>
In-Reply-To: <215408.rc1133152838@nixpkgs.nixlore.dev>
References: <215408@nixpkgs.nixlore.dev> <215408.rc1133152838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215408#discussion_r1133156225
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -20,10 +20,20 @@ let
>    shortTarget = if targetIsJSON then
>        (lib.removeSuffix ".json" (builtins.baseNameOf "${target}"))
>      else target;
> -  ccForBuild = "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc";
> -  cxxForBuild = "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}c++";
> -  ccForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
> -  cxxForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
> +  makeCc = stdenv: lang:

The main reason for this change is the check on `stdenv.cc.isClang`. Feel free to suggest readability improvements!
