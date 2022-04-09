From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: patch certificate CN verification
Date: Sat, 09 Apr 2022 13:40:54 +0000
Message-ID: <167993.rc846632865@nixpkgs.nixlore.dev>
In-Reply-To: <167993.patch.0fad2b34c4e1@nixpkgs.nixlore.dev>
References: <167993@nixpkgs.nixlore.dev> <167993.patch.0fad2b34c4e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167993#discussion_r846632865
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -66,6 +66,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./7.79.1-darwin-no-systemconfiguration.patch
> +    ./7.82.0-openssl-fix-CN-check.patch

This seems to be mostly the [exact same patch as upstream](https://patch-diff.githubusercontent.com/raw/curl/curl/pull/8560.patch). If possible, I'd recommend `fetchpatch` instead of adding yet another file on the repo, if it's accessible online.
