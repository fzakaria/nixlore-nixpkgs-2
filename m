From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa (+stdenv / meson): fix cross-compilation support w/ llvm
Date: Wed, 22 Sep 2021 15:37:48 +0000
Message-ID: <138569.rc714070701@nixpkgs.nixlore.dev>
In-Reply-To: <138569.patch.5d30f708b952@nixpkgs.nixlore.dev>
References: <138569@nixpkgs.nixlore.dev> <138569.patch.5d30f708b952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138569#discussion_r714070701
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -136,6 +136,7 @@ self = stdenv.mkDerivation {
>      meson pkg-config ninja
>      intltool bison flex file
>      python3Packages.python python3Packages.Mako
> +    llvmPackages.llvm  # required for llvm-config-native

It's sketch that this is in `nativeBuildInputs`, because we want `llvm-config-native` to be from `llvm` that runs on the host platform. I suspect this working because this might not be spliced for some reason, but that is not good. `llvmPackages.libllvm` up above should have `llvm-config-native` in its dev output.
