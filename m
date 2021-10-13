From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa (+stdenv / meson): fix cross-compilation support w/ llvm
Date: Wed, 13 Oct 2021 17:26:26 +0000
Message-ID: <138569.rc728296201@nixpkgs.nixlore.dev>
In-Reply-To: <138569.rc714070701@nixpkgs.nixlore.dev>
References: <138569@nixpkgs.nixlore.dev> <138569.rc714070701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138569#discussion_r728296201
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

I thought about this some more, and I think this is because only nativeBuildInputs are added to the PATH due to strictDeps being enabled (by default when cross-compiling, as it should be). Does that sound logical?
