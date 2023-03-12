From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Rust sysroot
Date: Sun, 12 Mar 2023 20:47:23 +0000
Message-ID: <215408.rc1133320093@nixpkgs.nixlore.dev>
In-Reply-To: <215408.rc1133152838@nixpkgs.nixlore.dev>
References: <215408@nixpkgs.nixlore.dev> <215408.rc1133152838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215408#discussion_r1133320093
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

I just remembered the real reason: I was tumbling over [some compiler/linker detection logic in rustc](https://github.com/rust-lang/rust/blob/cae3c936eb963cedc6523baeeaa9a58d13fa4c2e/compiler/rustc_codegen_ssa/src/back/link.rs#L1232) that passed the wrong parameters to lld.

I'm leaving the commit out unless someone else can test it successfully.
