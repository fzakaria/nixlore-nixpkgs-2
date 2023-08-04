From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: use stdenv libc++ on Darwin
Date: Fri, 04 Aug 2023 21:59:40 +0000
Message-ID: <245641.rc1284875717@nixpkgs.nixlore.dev>
In-Reply-To: <245641.patch.efdf4e9d1f05@nixpkgs.nixlore.dev>
References: <245641@nixpkgs.nixlore.dev> <245641.patch.efdf4e9d1f05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245641#discussion_r1284875717
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -27,6 +32,15 @@ let
> [...]
> +          libcxx = pkgs.llvmPackages.libcxx;
> +          extraPackages = [
> +            pkgs.llvmPackages.libcxxabi
> +            (pkgs.llvmPackages_15.compiler-rt.override {
> +              inherit (pkgs.llvmPackages) libcxxabi;
> +            })
> +          ];
>          }

Now that `llvmPackages_15` is repeated twice, can we turn this into a function, something like:
```
if pkgs.stdenv.isDarwin then
  # Comments here
  let makeSwiftClang = stdenvLLVM: targetLLVM:
      ...
  in
  makeSwiftClang pkgs.llvmPackages llvmPackages_15
