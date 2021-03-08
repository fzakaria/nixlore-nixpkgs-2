From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: bootstrap riscv64-linux (Step 1)
Date: Mon, 08 Mar 2021 15:09:12 +0000
Message-ID: <115406.rc589494682@nixpkgs.nixlore.dev>
In-Reply-To: <115406.rc589417316@nixpkgs.nixlore.dev>
References: <115406@nixpkgs.nixlore.dev> <115406.rc589417316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115406#discussion_r589494682
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -64,6 +64,7 @@ let
>      else if targetPlatform.system == "aarch64-linux"  then "${libc_lib}/lib/ld-linux-aarch64.so.1"
>      else if targetPlatform.system == "powerpc-linux"  then "${libc_lib}/lib/ld.so.1"
>      else if targetPlatform.isMips                     then "${libc_lib}/lib/ld.so.1"
> +    else if targetPlatform.system == "riscv64-linux"  then "${libc_lib}/lib/ld-linux-riscv64-lp64d.so.1"

@SuperSandro2000 
> Maybe we want to add targetPlatform.isRiscv64 ?

`lp64d` (part of `so` name) is just one of riscv64 ABIs. User-defined riscv64 platform may use other ABIs.
