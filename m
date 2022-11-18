From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rdkit: 2022.03.5 -> 2022.09.1
Date: Fri, 18 Nov 2022 17:09:46 +0000
Message-ID: <201735.rc1026679389@nixpkgs.nixlore.dev>
In-Reply-To: <201735.patch.af13f1dd9e39@nixpkgs.nixlore.dev>
References: <201735@nixpkgs.nixlore.dev> <201735.patch.af13f1dd9e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201735#discussion_r1026679389
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
> @@ -51,35 +51,35 @@ buildPythonPackage rec {
> [...]
> -    cp source/External/FreeSASA/freesasa2.c source/External/FreeSASA/freesasa/src
> -    ln -s ${rapidjson} source/External/rapidjson-1.1.0
> -  '';
> +    cp -r $src/* .
> +    find . -type d -exec chmod +w {} +
> +
> +    mkdir External/AvalonTools/avalon
> +    ln -s ${external.avalon}/* External/AvalonTools/avalon

Changed this and YAeHMOP to link instead of copy
