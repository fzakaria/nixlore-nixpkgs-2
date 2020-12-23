From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Wed, 23 Dec 2020 17:24:36 +0000
Message-ID: <107126.rc548067306@nixpkgs.nixlore.dev>
In-Reply-To: <107126.rc545516229@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev> <107126.rc545516229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#discussion_r548067306
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -28,14 +28,24 @@ stdenv.mkDerivation rec {
> [...]
> +    "--enable-ndb"
>      "--localstatedir=/var"
>      "--sharedstatedir=/com"
>    ];
>  
> -  postPatch = ''
> -    # For Python3, the original expression evaluates as 'python3.4' but we want 'python3.4m' here
> -    substituteInPlace configure.ac --replace 'python''${PYTHON_VERSION}' ${python.executable}

Ah... this problem actually solved itself in that we don't have a 'm' suffix anymore and this should indeed be removed :)

https://docs.python.org/3/whatsnew/3.8.html#build-and-c-api-changes


> Only python3.8 program is installed, python3.8m program is gone.
> Only python3.8-config script is installed, python3.8m-config script is gone.
> The m flag has been removed from the suffix of dynamic library filenames: extension modules in the standard library as well as those produced and installed by third-party packages, like those downloaded from PyPI. On Linux, for example, the Python 3.7 suffix .cpython-37m-x86_64-linux-gnu.so became .cpython-38-x86_64-linux-gnu.so in Python 3.8.
```
