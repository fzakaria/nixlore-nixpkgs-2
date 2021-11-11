From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyTorch: Reduce closure size by ~500MB
Date: Thu, 11 Nov 2021 13:57:11 +0000
Message-ID: <144814.rc747520359@nixpkgs.nixlore.dev>
In-Reply-To: <144814.patch.504579519771@nixpkgs.nixlore.dev>
References: <144814@nixpkgs.nixlore.dev> <144814.patch.504579519771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144814#discussion_r747520359
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -271,7 +273,8 @@ in buildPythonPackage rec {
>        --replace \''${_IMPORT_PREFIX}/lib "$lib/lib"
>  
>      mkdir $lib
> -    cp -r $out/${python.sitePackages}/torch/lib     $lib/lib

I think this is a great idea! No need to have the libraries twice and they should be in the `lib` output (you can use the C++ parts without the Python parts, but not the other way around).
