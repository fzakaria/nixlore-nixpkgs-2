From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa (+stdenv / meson): fix cross-compilation support w/ llvm
Date: Wed, 13 Oct 2021 18:16:12 +0000
Message-ID: <138569.rc728333052@nixpkgs.nixlore.dev>
In-Reply-To: <138569.rc714070701@nixpkgs.nixlore.dev>
References: <138569@nixpkgs.nixlore.dev> <138569.rc714070701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138569#discussion_r728333052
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

Yeah, I would do that. And hopefully I can add pkg-config files to LLVM within a year or so this becomes a moot point.
