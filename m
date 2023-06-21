From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmedge: fix build on x86_64-darwin
Date: Wed, 21 Jun 2023 11:45:49 +0000
Message-ID: <238931.rc1236868318@nixpkgs.nixlore.dev>
In-Reply-To: <238931.patch.c705bcbafa5c@nixpkgs.nixlore.dev>
References: <238931@nixpkgs.nixlore.dev> <238931.patch.c705bcbafa5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238931#discussion_r1236868318
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13795,9 +13795,9 @@ with pkgs;
>  
>    wasm-tools = callPackage ../tools/misc/wasm-tools { };
>  
> -  wasmedge = callPackage ../development/tools/wasmedge {
> -    llvmPackages = llvmPackages_12;
> -    inherit (darwin.apple_sdk.frameworks) Foundation;
> +  wasmedge = darwin.apple_sdk_11_0.callPackage ../development/tools/wasmedge {
> +    llvmPackages = darwin.apple_sdk_11_0.llvmPackages_12;

Oh no, that's not right.
