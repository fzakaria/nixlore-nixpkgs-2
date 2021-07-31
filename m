From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: prevent SSE2 instructions in i686 output
Date: Sat, 31 Jul 2021 15:06:04 +0000
Message-ID: <118917.rc680370026@nixpkgs.nixlore.dev>
In-Reply-To: <118917.rc611203836@nixpkgs.nixlore.dev>
References: <118917@nixpkgs.nixlore.dev> <118917.rc611203836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118917#discussion_r680370026
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -125,6 +125,19 @@ in stdenv.mkDerivation rec {
> [...]
> +  # architecture (Pentium 4 and later). To be able to run NixOS i686-linux
> +  # on all 686 processors, we have to tell Rust to exclude SSE2 instructions,
> +  # as GCC does for the rest of userspace.
> +  optionalString stdenv.targetPlatform.isx86_32 ''
> +    substituteInPlace vendor/rustc-ap-rustc_target/src/spec/i686_unknown_linux_gnu.rs \
> +      --replace "pentium4" "pentiumpro"
> +    substituteInPlace compiler/rustc_target/src/spec/i686_unknown_linux_gnu.rs \
> +      --replace "pentium4" "pentiumpro"

or `optionalString (!stdenv.targetPlatform.sse2Support) ''`

there is no `targetPlatform.sse2Support`, but there is `targetPlatform.sse3Support` splitting `x86_64` processors to those who support SSE3 and who does not.

Adding `targetPlatform.sse2Support` to split `x86_32` processors in the same way seems natural
