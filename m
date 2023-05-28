From: "andres-nav" <andres-nav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbugs: init at 3.2.3
Date: Sun, 28 May 2023 10:43:24 +0000
Message-ID: <233506.rc1208503094@nixpkgs.nixlore.dev>
In-Reply-To: <233506.rc1208497206@nixpkgs.nixlore.dev>
References: <233506@nixpkgs.nixlore.dev> <233506.rc1208497206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233506#discussion_r1208503094
X-GitHub-Login: andres-nav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, gcc_multi

This package is mainly 64-bit, but previously @nevivurn told me a way to support also 32-bit architecture. In 64 bits the gcc_multi is needed because this package depends on a library of gnu/stub-32.h, but in 32-bit it doesn't. 
Probably, this library is to be able to compile the package for 64 bit architecture, otherwise it does not compile.

I have tried in building and running the program in both architectures and they work without a problem.

I don't know if pkgsi686Linux is able to package for 64 bit (I am new :)).
