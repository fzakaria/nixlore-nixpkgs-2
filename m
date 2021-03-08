From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: bootstrap riscv64-linux (Step 1)
Date: Mon, 08 Mar 2021 13:24:40 +0000
Message-ID: <115406.rc589417316@nixpkgs.nixlore.dev>
In-Reply-To: <115406.patch.3b069a2ef810@nixpkgs.nixlore.dev>
References: <115406@nixpkgs.nixlore.dev> <115406.patch.3b069a2ef810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115406#discussion_r589417316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -64,6 +64,7 @@ let
>      else if targetPlatform.system == "aarch64-linux"  then "${libc_lib}/lib/ld-linux-aarch64.so.1"
>      else if targetPlatform.system == "powerpc-linux"  then "${libc_lib}/lib/ld.so.1"
>      else if targetPlatform.isMips                     then "${libc_lib}/lib/ld.so.1"
> +    else if targetPlatform.system == "riscv64-linux"  then "${libc_lib}/lib/ld-linux-riscv64-lp64d.so.1"

Maybe we want to add targetPlatform.isRiscv64 ?
