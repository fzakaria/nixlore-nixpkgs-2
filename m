From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.py-air-control: init at 2.1.0
Date: Fri, 27 Nov 2020 03:02:20 +0000
Message-ID: <105078.rc531359451@nixpkgs.nixlore.dev>
In-Reply-To: <105078.patch.b4c38bc84197@nixpkgs.nixlore.dev>
References: <105078@nixpkgs.nixlore.dev> <105078.patch.b4c38bc84197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105078#discussion_r531359451
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coapthon3/default.nix b/pkgs/development/python-modules/coapthon3/default.nix
> @@ -11,6 +11,9 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ cachetools ];
>  
> +  # Disabling tests because they are not included in the package.
> +  doCheck = false;
> +

Having disabled tests, consider adding

```nix
  pythonImportsCheck = [ "coapthon" ];
```

which will at least validate that it's possible to import the package.
