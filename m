From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Wed, 21 Dec 2022 14:27:33 +0000
Message-ID: <195606.rc1054449252@nixpkgs.nixlore.dev>
In-Reply-To: <195606.rc1053635352@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev> <195606.rc1053635352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#discussion_r1054449252
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13889,18 +13889,17 @@ with pkgs;
>    };
>  
>    inherit (callPackages ../development/compilers/crystal {
> -    llvmPackages = if stdenv.system == "aarch64-darwin" then llvmPackages_11 else llvmPackages_10;
> +    llvmPackages = llvmPackages_13;

:/ Closest discussion I could find: https://discourse.nixos.org/t/nixpkgs-aarch64-darwin-build-m1-uses-wrong-old-clang-how-to-fix/ (in our case x86_64 instead of aarch64)

the suggested change adds clang-unwrapped to PATH https://github.com/NixOS/nixpkgs/blob/6de161729c81dc98e844793cc9c8fda29d5ef62a/pkgs/build-support/libredirect/default.nix#L35-L49

Someone on darwin needs to give it a try otherwise I'll just revert to llvmPackages_11 for x86_64

The nix build definitely downloaded clang-13:
```
...
/nix/store/5b4s502i0ifbivjfb0pwxjlf7vrwgr2v-clang-13.0.1-lib
...
/nix/store/dx1q2d5zh3f45y8amkisy5lbq9b48zsx-clang-13.0.1
...
/nix/store/myqkicxg2zg8wmc84k048hn6fznilqm9-clang-wrapper-13.0.1
...
```
> https://logs.nix.ci/?attempt_id=65e680ba-2ce4-4aae-8375-2b4107302113&key=nixos%2Fnixpkgs.195606
