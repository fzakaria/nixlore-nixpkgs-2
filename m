From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Tue, 24 Nov 2020 17:08:01 +0000
Message-ID: <89793.rc529738954@nixpkgs.nixlore.dev>
In-Reply-To: <89793.rc523732626@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.rc523732626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r529738954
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

A lot of `AssertionError: assert 'linux' == 'win32'` and `OSError: ctypes.util.find_library() did not manage to locate a library called 'm'`
