From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: cont. remove <cyclades.h> from libsanitizer
Date: Wed, 29 Sep 2021 10:02:22 +0000
Message-ID: <139812.rc718354162@nixpkgs.nixlore.dev>
In-Reply-To: <139812.rc718352715@nixpkgs.nixlore.dev>
References: <139812@nixpkgs.nixlore.dev> <139812.rc718352715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139812#discussion_r718354162
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/rocm/compiler-rt/default.nix b/pkgs/development/compilers/llvm/rocm/compiler-rt/default.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./compiler-rt-codesign.patch # Revert compiler-rt commit that makes codesign mandatory
> -  ];
> +  ] ++ [ ../../common/compiler-rt/libsanitizer-no-cyclades-rocm.patch ];

After reading your comment, my question is answered:

This would be the preferred way:
```
(fetchpatch { url = "https://reviews.llvm.org/file/data/nrhbpc5axblqwx2xyyzv/PHID-FILE-wwcpjvquusomoddmqcwo/file"; sha256 = "<the actual hash>"; })
```
