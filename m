From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pythonix: 0.1.6 -> 0.1.7, fix python module
Date: Sat, 02 Jan 2021 23:14:39 +0000
Message-ID: <108259.rc550931607@nixpkgs.nixlore.dev>
In-Reply-To: <108259.rc550930660@nixpkgs.nixlore.dev>
References: <108259@nixpkgs.nixlore.dev> <108259.rc550930660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108259#discussion_r550931607
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonix/default.nix b/pkgs/development/python-modules/pythonix/default.nix
> @@ -18,6 +18,10 @@ buildPythonPackage rec {
>  
>    buildInputs = [ nix boost ];
>  
> +  postInstall = ''
> +    PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH python -c "import nix"

Yeah I had tried that but oddly I get this error:
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: nix
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/m7080pw0ryjk0jhljp55rq1hd2qy8gki-python3-3.8.6/lib/python3.8/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1014, in _gcd_import
  File "<frozen importlib._bootstrap>", line 991, in _find_and_load
  File "<frozen importlib._bootstrap>", line 973, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'nix'
```
And yet the manual check works, as well as the resulting package in a nix-shell. Maybe pythonImportsCheck doesn't work with the meson build?
