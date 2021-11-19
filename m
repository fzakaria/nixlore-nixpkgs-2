From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tumpa: wrapQtAppsHook
Date: Fri, 19 Nov 2021 21:41:26 +0000
Message-ID: <146437.rc753549286@nixpkgs.nixlore.dev>
In-Reply-To: <146437.patch.eecd76013cb9@nixpkgs.nixlore.dev>
References: <146437@nixpkgs.nixlore.dev> <146437.patch.eecd76013cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146437#discussion_r753549286
X-GitHub-Login: SuperSandro2000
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

```suggestion
  tumpa = callPackage ../development/python-modules/tumpa {
    inherit (pkgs.libsForQt5) wrapQtAppsHook
  };
```
I think this should be more compatible for pythonPackages and reduce the amount of unexpected things happening.
