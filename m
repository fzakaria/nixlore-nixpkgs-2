From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb_{10, 11}: polish the cmakeFlags
Date: Fri, 09 Oct 2020 08:36:16 +0000
Message-ID: <100070.rc502274767@nixpkgs.nixlore.dev>
In-Reply-To: <100070.patch.b7c7d198c2e6@nixpkgs.nixlore.dev>
References: <100070@nixpkgs.nixlore.dev> <100070.patch.b7c7d198c2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100070#discussion_r502274767
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/lldb.nix b/pkgs/development/compilers/llvm/10/lldb.nix
> @@ -43,21 +43,21 @@ stdenv.mkDerivation (rec {
> [...]
>    ];
>  
> -  CXXFLAGS = "-fno-rtti";
>    hardeningDisable = [ "format" ];
>  
>    cmakeFlags = [
> -    "-DLLDB_CODESIGN_IDENTITY=" # codesigning makes nondeterministic
> +    "-DCMAKE_CXX_FLAGS=-fno-rtti"

AFAIK the `LLVM_ENABLE_RTTI` flag is made for this, per warning from `cmake`.
