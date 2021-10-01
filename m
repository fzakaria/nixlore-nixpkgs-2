From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa (+stdenv / meson): fix cross-compilation support w/ llvm
Date: Fri, 01 Oct 2021 16:48:15 +0000
Message-ID: <138569.rc720397254@nixpkgs.nixlore.dev>
In-Reply-To: <138569.rc714070701@nixpkgs.nixlore.dev>
References: <138569@nixpkgs.nixlore.dev> <138569.rc714070701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138569#discussion_r720397254
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -136,6 +136,7 @@ self = stdenv.mkDerivation {
>      meson pkg-config ninja
>      intltool bison flex file
>      python3Packages.python python3Packages.Mako
> +    llvmPackages.llvm  # required for llvm-config-native

It's indeed probably because of something related to splicing (llvmPackages is overridden on top-level). I'll try if it helps to directly use llvmPackages_latest in the mesa package definition, we can then think up a solution based on that.

Edit: Hmm, I can't get it to work.

Indeed, the llvmPackages.libllvm seems to have llvm-config-native in it's dev output: `tree $(nix-build -A pkgsCross.aarch64-multiplatform.llvmPackages_latest.libllvm.dev) | grep llvm-config`. Not sure why meson doesn't pick it up then... (I removed the top-level override to prevent any splicing issues).
