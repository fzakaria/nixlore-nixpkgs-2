From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheStdenv: `replaceStdenv = ccacheStdenv` cause llvmPackages.stdenv could not find clang
Date: Sat, 15 Jul 2023 10:08:35 +0000
Message-ID: <243397.c1636727336@nixpkgs.nixlore.dev>
In-Reply-To: <243397@nixpkgs.nixlore.dev>
References: <243397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243397#issuecomment-1636727336
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a working solution for `llvmPackages.stdenv`.
Removing:
```nix
nixpkgs.config.replaceStdenv = { pkgs }: pkgs.ccacheStdenv;
```
and directly replace `llvmPackages.stdenv` in an nixpkgs overlay:
```nix
nixpkgs.overlays = [(final: prev: {
	llvmPackages.stdenv = final.ccacheStdenv.override { stdenv = prev.llvmPackages.stdenv; };
})];
```
However, this trick does not work with `stdenv`, it will cause infinite loop.
if the line `replaceStdenv = ccacheStdenv` was not removed, the problem still occurs, even manually replace `llvmPackages.stdenv` manually.
