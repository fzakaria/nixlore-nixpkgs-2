From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Tue, 04 Apr 2023 14:09:23 +0000
Message-ID: <206949.rc1157316960@nixpkgs.nixlore.dev>
In-Reply-To: <206949.rc1157297858@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev> <206949.rc1157297858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949#discussion_r1157316960
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/default.nix b/pkgs/development/compilers/chicken/5/default.nix
> @@ -1,19 +1,39 @@
> [...]
>  
> -  self = {
> +  self = with lib; {
>      pkgs = self;
>  
> -    fetchegg = callPackage ./fetchegg { };
> +    fetchegg = { name, version, sha256, ... }:
> +      fetchzip {

`fetchurl` does not unzip the file and we need it unzipped for `eggDerivation`. But we could switch to `hash` if `sha256` is a dealbreaker.
