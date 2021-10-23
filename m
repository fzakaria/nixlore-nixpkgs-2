From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: bootstrap riscv64-linux (Step 1)
Date: Sat, 23 Oct 2021 14:53:39 +0000
Message-ID: <115406.rc734978832@nixpkgs.nixlore.dev>
In-Reply-To: <115406.patch.3b069a2ef810@nixpkgs.nixlore.dev>
References: <115406@nixpkgs.nixlore.dev> <115406.patch.3b069a2ef810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115406#discussion_r734978832
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -81,6 +81,8 @@ let
>      else if targetPlatform.system == "aarch64-linux"  then "${sharedLibraryLoader}/lib/ld-linux-aarch64.so.1"
>      else if targetPlatform.system == "powerpc-linux"  then "${sharedLibraryLoader}/lib/ld.so.1"
>      else if targetPlatform.isMips                     then "${sharedLibraryLoader}/lib/ld.so.1"
> +    # `ld-linux-riscv{32,64}-<abi>.so.1`
> +    else if targetPlatform.isRiscV                    then "${libc_lib}/lib/ld-linux-riscv*.so.1"

Should be "shared library loader" like the others.
