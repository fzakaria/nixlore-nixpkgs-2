From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_rocm.llvm: build on big-parallel
Date: Tue, 16 May 2023 20:30:59 +0000
Message-ID: <232279.rc1195664199@nixpkgs.nixlore.dev>
In-Reply-To: <232279.rc1195651289@nixpkgs.nixlore.dev>
References: <232279@nixpkgs.nixlore.dev> <232279.rc1195651289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232279#discussion_r1195664199
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/rocm/default.nix b/pkgs/development/compilers/llvm/rocm/default.nix
> @@ -29,6 +29,7 @@ let
>    # Stage 1
>    # Base
>    llvm = callPackage ./llvm.nix {
> +    requiredSystemFeatures = [ "big-parallel" ];

Well kind of? You wouldn't notice any difference on a local build, but if you have your own distributed nix build environment, it would also affect that too. I'm not actually 100% sure what it corresponds to. I feel like it must be documented somewhere, but I can't find anything.

From what I know, it's intended as a tag dedicated for building large projects like llvm, firefox, libreoffice, ..., but I'm not sure if there are any official hard limits on what resources it requires.
