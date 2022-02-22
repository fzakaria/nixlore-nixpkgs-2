From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: 4.2.7 -> 4.2.11
Date: Tue, 22 Feb 2022 13:50:04 +0000
Message-ID: <161240.rc811965705@nixpkgs.nixlore.dev>
In-Reply-To: <161240.rc811467138@nixpkgs.nixlore.dev>
References: <161240@nixpkgs.nixlore.dev> <161240.rc811467138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161240#discussion_r811965705
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/irods/default.nix b/pkgs/tools/filesystems/irods/default.nix
> @@ -1,27 +1,29 @@
> [...]
> +{ lib, stdenv, fetchFromGitHub, bzip2, zlib, autoconf, automake, cmake, gnumake, help2man , texinfo, libtool , cppzmq , libarchive, avro-cpp_llvm, boost, jansson, zeromq, openssl , pam, libiodbc, libkrb5, gcc, libcxx, which, catch2, nanodbc_llvm, fmt, nlohmann_json, spdlog }:
>  
>  let
>    avro-cpp=avro-cpp_llvm;
> +  nanodbc=nanodbc_llvm;
>  in
>  let
>    common = import ./common.nix {

Sorry, I don't understand. What we need here, is nanodbc to be compiled with llvm even on linux platform, so we get the definition of nanodbc_llvm from all-packages.nix:
```
    stdenv = llvmPackages.libcxxStdenv;
    [...]
    nanodbc_llvm = nanodbc.override { inherit stdenv; };
```
