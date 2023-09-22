From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: define default C&C++ versions for compilers
Date: Fri, 22 Sep 2023 18:25:57 +0000
Message-ID: <255979.rc1334701383@nixpkgs.nixlore.dev>
In-Reply-To: <255979.rc1329333271@nixpkgs.nixlore.dev>
References: <255979@nixpkgs.nixlore.dev> <255979.rc1329333271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255979#discussion_r1334701383
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/clang/default.nix b/pkgs/development/compilers/llvm/10/clang/default.nix
> @@ -90,6 +90,8 @@ let
>      passthru = {
>        inherit libllvm;
>        isClang = true;
> +      defaultCStandard = 11;

This is another reason why it's better to detect "is the compiler going to use a standard equal to or later than XYZ" like autoconf does -- no need to encode the entire list of standards in nix, along with their partial order.
