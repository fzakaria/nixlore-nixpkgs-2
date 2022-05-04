From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Wed, 04 May 2022 04:26:57 +0000
Message-ID: <147986.rc864447991@nixpkgs.nixlore.dev>
In-Reply-To: <147986.rc864442463@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev> <147986.rc864442463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#discussion_r864447991
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -141,16 +142,21 @@ let
> [...]
> +    bootBintoolsNoLibc = null;
> +    bootBintools = null;
> +  };
>  
>    # LTO requires LLVM bintools including ld.lld and llvm-ar.
>    buildStdenv = overrideCC llvmPackages.stdenv (llvmPackages.stdenv.cc.override {
> -    inherit (llvmPackages) bintools;
> +    bintools = if ltoSupport then buildPackages.rustc.llvmPackages.bintools else stdenv.cc.bintools;

llvm bintools are having trouble creating binaries for riscv, namely linker relaxation is not implemented, let alone LTO. This change ensures llvm bintools are only used when required as in LTO, to workaround such troubles.
