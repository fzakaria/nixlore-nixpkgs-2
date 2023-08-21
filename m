From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.python-swiftclient: patch out duplicate script
Date: Mon, 21 Aug 2023 14:02:25 +0000
Message-ID: <249854.rc1300158131@nixpkgs.nixlore.dev>
In-Reply-To: <249854.patch.982923c3e58b@nixpkgs.nixlore.dev>
References: <249854@nixpkgs.nixlore.dev> <249854.patch.982923c3e58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249854#discussion_r1300158131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-swiftclient/default.nix b/pkgs/development/python-modules/python-swiftclient/default.nix
> @@ -22,6 +22,13 @@ buildPythonPackage rec {
>      hash = "sha256-Hj3fmYzL6n3CWqbfjrPffTi/S8lrBl8vhEMeglmBezM=";
>    };
>  
> +  # remove duplicate script that will be created by setuptools from the
> +  # entry_points section of setup.cfg
> +  postPatch = ''
> +    sed -i '/^scripts =/d' setup.cfg
> +    sed -i '/bin\/swift/d' setup.cfg

This could be combined into one sed call
