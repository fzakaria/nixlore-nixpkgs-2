From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 00:24:24 +0000
Message-ID: <258614.rc1418153879@nixpkgs.nixlore.dev>
In-Reply-To: <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1418153879
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/compiler-rt/default.nix b/pkgs/development/compilers/llvm/17/compiler-rt/default.nix
> @@ -0,0 +1,154 @@
> [...]
> +
> +let
> +
> +  useLLVM = stdenv.hostPlatform.useLLVM or false;
> +  bareMetal = stdenv.hostPlatform.parsed.kernel.name == "none";
> +  haveLibc = stdenv.cc.libc != null;
> +  isDarwinStatic = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic;
> +  inherit (stdenv.hostPlatform) isMusl isGnu;

```suggestion
  inherit (stdenv.hostPlatform) isMusl;
```
