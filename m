From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Sat, 30 Jan 2021 09:37:39 +0000
Message-ID: <105815.rc567223774@nixpkgs.nixlore.dev>
In-Reply-To: <105815.rc557891295@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.rc557891295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r567223774
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -1,48 +1,60 @@
> -{ stdenv, fetchurl, perl, unzip, glibc, zlib, setJavaClassPath }:
> +{ stdenv, fetchurl, perl, unzip, glibc, zlib, setJavaClassPath, lib, darwin, openssl }:
>  
>  let
> +  platform = if stdenv.isDarwin then "darwin-amd64" else "linux-amd64";
>    common = javaVersion:
>      let
> +      javaVersionPlatform = "${javaVersion}-${platform}";

`javaVersion` is a parameter of the function `common`.  Strings "8" and "11" is passed from here:
https://github.com/NixOS/nixpkgs/blob/c5785e1d01c7f646aad6e266c84ca5001c8c3af9/pkgs/development/compilers/graalvm/community-edition.nix#L215-L216
