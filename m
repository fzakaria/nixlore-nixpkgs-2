From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Tue, 30 Nov 2021 16:45:50 +0000
Message-ID: <147986.rc759469311@nixpkgs.nixlore.dev>
In-Reply-To: <147986.rc759462777@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev> <147986.rc759462777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#discussion_r759469311
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -116,8 +126,8 @@ let
>    # doesn't work on it. For now it is fine since ltoSupport implies no Darwin.
>    buildStdenv = if ltoSupport
>                  # LTO requires LLVM bintools including ld.lld and llvm-ar.
> -                then overrideCC llvmPackages.stdenv (llvmPackages.stdenv.cc.override {
> -                  inherit (llvmPackages) bintools;
> +                then overrideCC llvmPackagesStdenv.stdenv (llvmPackagesStdenv.stdenv.cc.override {

llvmPackagesStdenv is actually a name for llvmPackages *for* Stdenv, not a stdenv
