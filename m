From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Thu, 07 Jan 2021 15:43:47 +0000
Message-ID: <105815.rc553409127@nixpkgs.nixlore.dev>
In-Reply-To: <105815.rc550913281@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.rc550913281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r553409127
X-GitHub-Login: glittershark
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

actually upon looking further I agree that this probably isn't worth it
