From: "stevana" <stevana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Sun, 03 Jan 2021 09:57:57 +0000
Message-ID: <105815.rc550983629@nixpkgs.nixlore.dev>
In-Reply-To: <105815.rc550913281@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.rc550913281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r550983629
X-GitHub-Login: stevana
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

Unfortunately not, because the `graalvm` release artifacts use "linux-amd64" in the url rather than "x86_64-linux" (= `stdenv.system`).
