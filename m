From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: use official build settings
Date: Sat, 24 Oct 2020 10:14:51 +0000
Message-ID: <101467.rc511378813@nixpkgs.nixlore.dev>
In-Reply-To: <101467.patch.7e353a307e44@nixpkgs.nixlore.dev>
References: <101467@nixpkgs.nixlore.dev> <101467.patch.7e353a307e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101467#discussion_r511378813
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -195,48 +203,26 @@ let
> [...]
>      '' + optionalString stdenv.isAarch64 ''
>        substituteInPlace build/toolchain/linux/BUILD.gn \
>          --replace 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
> -    '' + optionalString stdenv.cc.isClang ''
> -      mkdir -p third_party/llvm-build/Release+Asserts/bin
> -      ln -s ${stdenv.cc}/bin/clang              third_party/llvm-build/Release+Asserts/bin/clang
> -      ln -s ${stdenv.cc}/bin/clang++            third_party/llvm-build/Release+Asserts/bin/clang++
> -      ln -s ${llvmPackages.llvm}/bin/llvm-ar    third_party/llvm-build/Release+Asserts/bin/llvm-ar

Guess that part is now covered via `custom_toolchain` and `host_toolchain`.
