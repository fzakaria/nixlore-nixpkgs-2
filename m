From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Start to break up static overlay
Date: Sun, 20 Dec 2020 23:50:33 +0000
Message-ID: <107238.rc546454453@nixpkgs.nixlore.dev>
In-Reply-To: <107238.patch.8e4823218055@nixpkgs.nixlore.dev>
References: <107238@nixpkgs.nixlore.dev> <107238.patch.8e4823218055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107238#discussion_r546454453
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
> @@ -7,7 +7,7 @@
>  , profiledCompiler ? false
>  , langJit ? false
>  , staticCompiler ? false
> -, enableShared ? true
> +, enableShared ? !stdenv.hostPlatform.isStatic

Don't do this!!! We want the toolchain to be able to produce both static & shared. Otherwise we get mass rebuilds for no reason. GCC & LLVM should be capable of producing both shared & static binaries as we need them.
