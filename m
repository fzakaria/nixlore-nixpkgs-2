From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Thu, 11 Mar 2021 06:10:18 +0000
Message-ID: <115841.rc592089883@nixpkgs.nixlore.dev>
In-Reply-To: <115841.rc591941130@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev> <115841.rc591941130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#discussion_r592089883
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -68,21 +68,18 @@ stdenv.mkDerivation rec {
>    '';
>  
>  
> -  patches = lib.optionals stdenv.hostPlatform.isMusl [
> +  patches = let
> +    version = "eae8e06eee6e93e59139cf4d06e8414f681e20c9";
> +  in lib.optionals stdenv.hostPlatform.isMusl [

yes.
