From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Streamlit is out of date
Date: Mon, 12 Apr 2021 19:03:26 +0000
Message-ID: <118764.c818059726@nixpkgs.nixlore.dev>
In-Reply-To: <118764@nixpkgs.nixlore.dev>
References: <118764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118764#issuecomment-818059726
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my hack to get things working:

```nix
      (streamlit.overridePythonAttrs (old: rec {
        version = "0.79.0";

        src = pkgs.python38Packages.fetchPypi {
          inherit version;
          inherit (old) pname format;
          sha256 = "085br2yi5l4xrb12bn8iykw10fmix5jy80ycl1s53qgynl0wkhim";
        };
        propagatedBuildInputs = (lib.remove pkgs.python38Packages.tornado_5 old.propagatedBuildInputs) ++ (with pkgs.python38Packages; [
          cachetools
          pyarrow
          pydeck
          GitPython
          tornado
        ]);
      }))
```

And `pydeck` WIP:

```nix
  pydeck = (pkgs.python38Packages.buildPythonPackage rec {
    pname = "pydeck";
    version = "0.6.1";

    src = pkgs.python3Packages.fetchPypi {
      inherit pname version;
      sha256 = "1l18iy3l6cgqlxwf9bvqijy494hx4hsnj1nm9i2pabz94i24hcd4";
    };

    doCheck = false; # I don't know how to tell it where to find pytest

    nativeBuildInputs = with pkgs.python38Packages; [
      pytest
    ];
    propagatedBuildInputs = with pkgs.python38Packages; [
      ipykernel
      ipywidgets
      traitlets
      jinja2
      numpy
    ];
  });
```
