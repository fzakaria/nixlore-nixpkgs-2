From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 01:03:44 +0000
Message-ID: <213222.rc1090097362@nixpkgs.nixlore.dev>
In-Reply-To: <213222.patch.935f37448282@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.patch.935f37448282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090097362
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/riscv-gnu-toolchain/default.nix b/pkgs/development/compilers/riscv-gnu-toolchain/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +srcs_extracted = mapAttrs (name: value: extract value) srcs_fetched;
> +srcFlags = mapAttrsToList (name: value: "--with-${name}-src=${value}") srcs_extracted;
> +
> +in stdenv.mkDerivation rec {
> +  pname = "riscv-gnu-toolchain-" + isa;
> +  version = "2023.01.04";
> +
> +  buildInputs = [ autoconf automake flock curl python3 libmpc gawk bison flex texinfo gperf libtool expat.dev gmp.dev mpfr.dev ];

see previous comment on `nativeBuildInputs` and `buildInputs`
