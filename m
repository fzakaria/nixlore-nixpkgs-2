From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SPIRV-LLVM-Translator: Add llvm-spirv tool; libclc: 11.0.1 -> 12.0.1
Date: Sat, 09 Apr 2022 11:36:38 +0000
Message-ID: <162603.rc846621110@nixpkgs.nixlore.dev>
In-Reply-To: <162603.patch.266b01d1d421@nixpkgs.nixlore.dev>
References: <162603@nixpkgs.nixlore.dev> <162603.patch.266b01d1d421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162603#discussion_r846621110
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
> @@ -30,6 +30,14 @@ stdenv.mkDerivation rec {
>    # FIXME: CMake tries to run "/llvm-lit" which of course doesn't exist
>    doCheck = false;
>  
> +  postBuild = ''
> +    make llvm-spirv

I think it would be cleaner to set
```nix
makeFlags = [ "all" "llvm-spirv" ];
```

Rather than adding a `postBuild` phase, but it's a small thing.
