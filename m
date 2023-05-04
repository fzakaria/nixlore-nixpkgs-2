From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_latest: move to aliases.nix
Date: Thu, 04 May 2023 16:59:57 +0000
Message-ID: <229852.rc1185280337@nixpkgs.nixlore.dev>
In-Reply-To: <229852.patch.9a7f2b9d3c51@nixpkgs.nixlore.dev>
References: <229852@nixpkgs.nixlore.dev> <229852.patch.9a7f2b9d3c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229852#discussion_r1185280337
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14540,7 +14540,7 @@ with pkgs;
>    clang_16 = llvmPackages_16.clang;
>  
>    clang-tools = callPackage ../development/tools/clang-tools {
> -    llvmPackages = llvmPackages_latest;
> +    llvmPackages = llvmPackages_14;

Can we make this `llvmPackages` instead of pinning to `llvmPackages_14`? This package (just a wrapper) isn't sensitive to changes in LLVM and this seems like exactly the kind of thing we'd forget to bump.

```suggestion
```
