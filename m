From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin bootstrap-tools bump LLVM to 11
Date: Fri, 28 May 2021 10:12:38 +0000
Message-ID: <121055.rc641436010@nixpkgs.nixlore.dev>
In-Reply-To: <121055.rc633145605@nixpkgs.nixlore.dev>
References: <121055@nixpkgs.nixlore.dev> <121055.rc633145605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121055#discussion_r641436010
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -79,6 +87,7 @@ in rec {
>  
>        cp -rL ${llvmPackages.clang-unwrapped}/lib/clang $out/lib
>  
> +      cp -d ${llvmPackages.libclang}/lib/libclang-cpp*.dylib $out/lib
>        cp -d ${llvmPackages.libcxx}/lib/libc++*.dylib $out/lib
>        cp -d ${llvmPackages.libcxxabi}/lib/libc++abi*.dylib $out/lib
>        cp -d ${llvmPackages.llvm.lib}/lib/libLLVM.dylib $out/lib

Possibly, yeah. `llvmPackages` does however already hardcode the outputs in many places.
