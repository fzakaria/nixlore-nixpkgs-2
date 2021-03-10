From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Wed, 10 Mar 2021 23:13:19 +0000
Message-ID: <115841.rc591941130@nixpkgs.nixlore.dev>
In-Reply-To: <115841.patch.4399eede42a3@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev> <115841.patch.4399eede42a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#discussion_r591941130
X-GitHub-Login: SuperSandro2000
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

Is there a chance we can apply those patches all the time?
