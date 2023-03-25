From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/customisation: callPackageWith should abort with errors
Date: Sat, 25 Mar 2023 16:24:59 +0000
Message-ID: <222963.c1483863028@nixpkgs.nixlore.dev>
In-Reply-To: <222963@nixpkgs.nixlore.dev>
References: <222963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222963#issuecomment-1483863028
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in aliases.nix `  clang14Stdenv = lowPrio llvmPackages_14.stdenv;`

```
nix-repl> clang14Stdenv
«derivation /nix/store/jq47f76852r5dpzmvh0icfdcmqqgg5if-stdenv-darwin.drv»

nix-repl> llvmPackages_14.stdenv
«derivation /nix/store/jq47f76852r5dpzmvh0icfdcmqqgg5if-stdenv-darwin.drv»

nix-repl> llvmPackages_14.stdenv.cc
«derivation /nix/store/zmb1il9zqp7zan0h898ilxrid2a27p3s-clang-wrapper-14.0.6.drv»

nix-repl> clang14Stdenv.cc
«derivation /nix/store/zmb1il9zqp7zan0h898ilxrid2a27p3s-clang-wrapper-14.0.6.drv»

nix-repl> darwin.apple_sdk.clang14Stdenv
«derivation /nix/store/jq47f76852r5dpzmvh0icfdcmqqgg5if-stdenv-darwin.drv»

nix-repl> darwin.apple_sdk.clang14Stdenv.cc
«derivation /nix/store/zmb1il9zqp7zan0h898ilxrid2a27p3s-clang-wrapper-14.0.6.drv»
```

(aarch64-darwin)

weird... why would it break
