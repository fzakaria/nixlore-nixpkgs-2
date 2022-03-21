From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/testing: restrict arguments to makeTest
Date: Mon, 21 Mar 2022 22:12:09 +0000
Message-ID: <164660.rc831584965@nixpkgs.nixlore.dev>
In-Reply-To: <164660.patch.db6e76f5246f@nixpkgs.nixlore.dev>
References: <164660@nixpkgs.nixlore.dev> <164660.patch.db6e76f5246f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164660#discussion_r831584965
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33613,7 +33613,7 @@ with pkgs;
>              then import test
>              else test;
>            calledTest = if lib.isFunction loadedTest
> -            then callPackage loadedTest {}
> +            then loadedTest { inherit pkgs lib; }

This was supposed to be similar to applying the args in `import ./make-test-python.nix ({ pkgs, ...}: `.
I've added some commits to fix this and test it properly.
