From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages/libllvm:_do_not_include_static_arc?= =?utf-8?q?hives_when_shared_is_r=E2=80=A6?=
Date: Fri, 04 Mar 2022 12:09:52 +0000
Message-ID: <162607.rc819517607@nixpkgs.nixlore.dev>
In-Reply-To: <162607.rc819510207@nixpkgs.nixlore.dev>
References: <162607@nixpkgs.nixlore.dev> <162607.rc819510207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162607#discussion_r819517607
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/llvm/default.nix b/pkgs/development/compilers/llvm/10/llvm/default.nix
> @@ -244,6 +245,12 @@ in stdenv.mkDerivation (rec {
>      ln -s $lib/lib/libLLVM.dylib $lib/lib/libLLVM-${shortVersion}.dylib
>      ln -s $lib/lib/libLLVM.dylib $lib/lib/libLLVM-${release_version}.dylib
>    ''
> +  + optionalString (enableSharedLibraries) ''

Right, did so. Thanks!
