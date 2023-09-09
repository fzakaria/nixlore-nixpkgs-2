From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obinskit: fix hash and add necessary referer header
Date: Sat, 09 Sep 2023 17:22:32 +0000
Message-ID: <254242.rc1320612807@nixpkgs.nixlore.dev>
In-Reply-To: <254242.patch.1c37a8939048@nixpkgs.nixlore.dev>
References: <254242@nixpkgs.nixlore.dev> <254242.patch.1c37a8939048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254242#discussion_r1320612807
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obinskit/default.nix b/pkgs/applications/misc/obinskit/default.nix
> @@ -25,7 +25,8 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://s3.hexcore.xyz/occ/linux/tar/ObinsKit_${version}_x64.tar.gz";
> -    sha256 = "1kcn41wmwcx6q70spa9a1qh7wfrj1sk4v4i58lbnf9kc6vasw41a";
> +    curlOptsList = [ "--header" "Referer: https://www.hexcore.xyz/" ];
> +    sha256 = "sha256-KhCu1TZsJmcXRSWSTaYOMjt+IA4qqavBwaYzXnkgls0=";

```suggestion
    hash = "sha256-KhCu1TZsJmcXRSWSTaYOMjt+IA4qqavBwaYzXnkgls0=";
```
