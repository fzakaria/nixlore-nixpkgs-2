From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Tue, 04 Apr 2023 13:56:02 +0000
Message-ID: <206949.rc1157297858@nixpkgs.nixlore.dev>
In-Reply-To: <206949.patch.ca0335c064e5@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev> <206949.patch.ca0335c064e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949#discussion_r1157297858
X-GitHub-Login: wegank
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

I prefer to use `fetchurl` and pass `hash` instead of `sha256` here.
