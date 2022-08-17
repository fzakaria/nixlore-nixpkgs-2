From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: 3.0.3785 -> 4.0.4736
Date: Wed, 17 Aug 2022 19:10:46 +0000
Message-ID: <181126.rc948319907@nixpkgs.nixlore.dev>
In-Reply-To: <181126.patch.581f79afa8c5@nixpkgs.nixlore.dev>
References: <181126@nixpkgs.nixlore.dev> <181126.patch.581f79afa8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181126#discussion_r948319907
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp -prd *.dll *.so gozip func $out/bin
> +    cp -prd * gozip func $out/bin

Was this changed to be less granular for a reason? Furthermore, couldn't the explicit `gozip` and `func` arguments be removed since the wildcard matches everything?
