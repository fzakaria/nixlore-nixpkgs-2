From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Tue, 30 Nov 2021 16:38:51 +0000
Message-ID: <147986.rc759462777@nixpkgs.nixlore.dev>
In-Reply-To: <147986.patch.f6c57619358d@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev> <147986.patch.f6c57619358d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#discussion_r759462777
X-GitHub-Login: Mindavi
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

Is stdenv.stdenv needed?
