From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tumpa: wrapQtAppsHook
Date: Sun, 27 Feb 2022 12:52:15 +0000
Message-ID: <146437.rc815435257@nixpkgs.nixlore.dev>
In-Reply-To: <146437.rc753549286@nixpkgs.nixlore.dev>
References: <146437@nixpkgs.nixlore.dev> <146437.rc753549286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146437#discussion_r815435257
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9430,7 +9430,10 @@ in {
>  
>    tubeup = callPackage ../development/python-modules/tubeup { };
>  
> -  tumpa = callPackage ../development/python-modules/tumpa { };
> +  tumpa = pkgs.libsForQt5.callPackage ../development/python-modules/tumpa {
> +    inherit buildPythonPackage pythonOlder;
> +    inherit (self) setuptools pyside2 johnnycanencrypt;
> +  };

Thx for pinging. I'll take a look if I might want to borrow back. :-)
