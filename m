From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sail-riscv-rv32,sail-riscv-rv64: fix build on darwin
Date: Sat, 08 Apr 2023 21:58:23 +0000
Message-ID: <225346.rc1161162848@nixpkgs.nixlore.dev>
In-Reply-To: <225346.patch.07c7ec4d1a3d@nixpkgs.nixlore.dev>
References: <225346@nixpkgs.nixlore.dev> <225346.patch.07c7ec4d1a3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225346#discussion_r1161162848
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/sail-riscv/default.nix b/pkgs/applications/virtualization/sail-riscv/default.nix
> @@ -24,14 +25,23 @@ stdenv.mkDerivation rec {
>    buildInputs = with ocamlPackages; [ zlib linksem ];
>    strictDeps = true;
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/riscv/sail-riscv/pull/250/commits/8bd37c484b83a8ce89c8bb7a001b8ae34dc4d77f.patch";

Does this patch handle aarch64-darwin ?
