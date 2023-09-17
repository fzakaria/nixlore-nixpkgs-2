From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add libcxxabi include flag for LLVM
Date: Sun, 17 Sep 2023 21:37:12 +0000
Message-ID: <255488.rc1328148528@nixpkgs.nixlore.dev>
In-Reply-To: <255488.patch.42f329261698@nixpkgs.nixlore.dev>
References: <255488@nixpkgs.nixlore.dev> <255488.patch.42f329261698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255488#discussion_r1328148528
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
> @@ -30,6 +30,13 @@ in stdenv.mkDerivation {
>      $CXX -o cxx-check ${./cxx-main.cc}
>      ${emulator} ./cxx-check
>  
> +    # test for https://github.com/NixOS/nixpkgs/issues/214524#issuecomment-1431745905
> +    # .../include/cxxabi.h:20:10: fatal error: '__cxxabi_config.h' file not found
> +    # in libcxxStdenv
> +    echo "checking whether cxxabi.h can be included... " >&2
> +    $CXX -o include-cxxabi ${./include-cxxabi.cc}

This pr fixes this test for `tests.cc-wrapper.llvmTests.llvmPackages_{15,16}.libcxx`
