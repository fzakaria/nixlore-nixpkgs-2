From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycryptodome: Fix the cross compilation
Date: Sat, 20 Jun 2020 15:24:00 +0000
Message-ID: <91161.rc443138833@nixpkgs.nixlore.dev>
In-Reply-To: <91161.rc443126195@nixpkgs.nixlore.dev>
References: <91161@nixpkgs.nixlore.dev> <91161.rc443126195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91161#discussion_r443138833
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycryptodome/default.nix b/pkgs/development/python-modules/pycryptodome/default.nix
> @@ -9,6 +9,10 @@ buildPythonPackage rec {
>      sha256 = "f1add21b6d179179b3c177c33d18a2186a09cc0d3af41ff5ed3f377360b869f2";
>    };
>  
> +  preBuild = ''
> +    export LDSHARED="$CC -shared" # Fix cross compilation, defaults to gcc instead of $CC

https://stackoverflow.com/questions/5986256/python-distutils-gcc-path
and
https://stackoverflow.com/questions/5967065/python-distutils-not-using-correct-version-of-gcc/5968410#5968410
