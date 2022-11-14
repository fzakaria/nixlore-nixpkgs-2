From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Mon, 14 Nov 2022 20:39:35 +0000
Message-ID: <195606.rc1022043674@nixpkgs.nixlore.dev>
In-Reply-To: <195606.rc1021064369@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev> <195606.rc1021064369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#discussion_r1022043674
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -163,12 +179,13 @@ let
> [...]
> +        "release=1"
> +        "progress=1"
>        ];
>  
>        LLVM_CONFIG = "${llvmPackages.llvm.dev}/bin/llvm-config";
>  
>        FLAGS = [
> -        "--release"

The release flag moved to [`makeFlags`](https://github.com/NixOS/nixpkgs/pull/195606/files#diff-1205fbe1629d11896d8a36ee90fed97d79b6dbdf568bf4201483cdcf62a88318R182) (which has [the same effect as far as I am aware](https://github.com/crystal-lang/crystal/blob/master/Makefile#L33)) from the #173928 PR. Is there another reason to include it in `FLAGS`?
