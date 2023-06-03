From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Sat, 03 Jun 2023 11:57:37 +0000
Message-ID: <234859.rc1215462498@nixpkgs.nixlore.dev>
In-Reply-To: <234859.rc1214875248@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev> <234859.rc1214875248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#discussion_r1215462498
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/llvm.nix b/pkgs/os-specific/darwin/cctools/llvm.nix
> @@ -0,0 +1,89 @@
> [...]
> +    then "${lib.getBin llvmPackages.lld}/bin/ld64.lld"
> +    else "${lib.getBin cctools-port}/bin/ld";
> +
> +  inherit (stdenv.cc) targetPrefix;
> +in
> +stdenv.mkDerivation {
> +  pname = "cctools-llvm-${if useLLD then "lld" else "ld64-${cctoolsVersion}"}";
> +  version = llvmVersion;

This comment wasn't about the LLD part of the version, just the package version, but looking at your changes you seem to have settled on what I meant any way : )
