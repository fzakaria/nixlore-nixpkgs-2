From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: prevent SSE2 instructions in i686 output
Date: Sun, 11 Apr 2021 15:19:02 +0000
Message-ID: <118917.rc611203836@nixpkgs.nixlore.dev>
In-Reply-To: <118917.patch.ec6f1020e589@nixpkgs.nixlore.dev>
References: <118917@nixpkgs.nixlore.dev> <118917.patch.ec6f1020e589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118917#discussion_r611203836
X-GitHub-Login: Mic92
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

I would apply the patches unconditionally to avoid bitrot and also make rustc cross-compile correctly.
Ideally a patch file instead of `substituteInPlace` to make the build on upgrade fail otherwise....
