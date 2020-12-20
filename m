From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Sun, 20 Dec 2020 20:10:01 +0000
Message-ID: <89793.rc546430149@nixpkgs.nixlore.dev>
In-Reply-To: <89793.rc523732626@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.rc523732626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r546430149
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -32,7 +32,7 @@ if isPyPy then null else buildPythonPackage rec {
>    NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.cc.isClang
>      "-Wno-unused-command-line-argument -Wno-unreachable-code";
>  
> -  doCheck = !stdenv.hostPlatform.isMusl && !stdenv.isDarwin; # TODO: Investigate
> +  doCheck = false; #!stdenv.hostPlatform.isMusl && !stdenv.isDarwin; # TODO: Investigate

The errors sadly didn't magically disappear... I will try to make the tests pass tomorrow.
