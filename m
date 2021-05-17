From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Mon, 17 May 2021 16:39:06 +0000
Message-ID: <123323.rc633689093@nixpkgs.nixlore.dev>
In-Reply-To: <123323@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#discussion_r633689093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -143,7 +166,12 @@ let
> [...]
>      ] ++ nativeBuildInputs;
>  
> -    buildInputs = buildInputs ++ pythonPath;
> +    buildInputs =
> +      buildInputs ++ pythonPath
> +      ++ lib.optionals (format == "condabin") (
> +        [ alsaLib cups gcc-unwrapped.lib libGL ]
> +        ++ (with xorg; [ libSM libICE libX11 libXau libXdamage libXi libXrender libXrandr libXcomposite libXcursor libXtst libXScrnSaver])

```suggestion
    buildInputs = buildInputs ++ pythonPath
      ++ lib.optionals (format == "condabin") ([ alsaLib cups gcc-unwrapped.lib libGL ]
        ++ (with xorg; [ libSM libICE libX11 libXau libXdamage libXi libXrender libXrandr libXcomposite libXcursor libXtst libXScrnSaver])
```
