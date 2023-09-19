From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: define default C&C++ versions for compilers
Date: Tue, 19 Sep 2023 05:59:58 +0000
Message-ID: <255979.rc1329611417@nixpkgs.nixlore.dev>
In-Reply-To: <255979.rc1329333271@nixpkgs.nixlore.dev>
References: <255979@nixpkgs.nixlore.dev> <255979.rc1329333271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255979#discussion_r1329611417
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/clang/default.nix b/pkgs/development/compilers/llvm/10/clang/default.nix
> @@ -90,6 +90,8 @@ let
>      passthru = {
>        inherit libllvm;
>        isClang = true;
> +      defaultCStandard = 11;

That is a very astute observation. It seems I'll need to change to interface to a `defaultCxxStandardless = YY: ...` function. Bummer.
