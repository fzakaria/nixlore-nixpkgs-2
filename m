From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rdkit: 2022.03.5 -> 2022.09.1
Date: Fri, 18 Nov 2022 17:11:57 +0000
Message-ID: <201735.rc1026681288@nixpkgs.nixlore.dev>
In-Reply-To: <201735.rc1026107546@nixpkgs.nixlore.dev>
References: <201735@nixpkgs.nixlore.dev> <201735.rc1026107546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201735#discussion_r1026681288
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
> @@ -51,26 +51,27 @@ buildPythonPackage rec {
> [...]
>  
>    unpackPhase = ''
>      mkdir -p source/External/AvalonTools/avalon source/External/YAeHMOP/yaehmop source/External/FreeSASA/freesasa
>      cp -r ${src}/* source
> -    cp -r ${external.avalon}/SourceDistribution/* source/External/AvalonTools/avalon
> +    cp -r ${external.avalon}/* source/External/AvalonTools/avalon
>      cp -r ${external.yaehmop}/* source/External/YAeHMOP/yaehmop
>      cp -r ${external.freesasa}/* source/External/FreeSASA/freesasa

Thanks for the push on this. I changed to link `avalon` and `yaehmop` instead of copying (`freesasa` must still be copied because the source tree is modified), and tried to generally clean up the `unpackPhase`.
