From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Sat, 01 May 2021 19:25:04 +0000
Message-ID: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchPythonRequirements is a multi package fetcher for python/pypi similar to the one used by buildGoModule or fetchCrate for rust.

It downlaods python packages specified by a list of pip-style python requirements.
It requires a maximum date 'maxDate' being specified.

The result will be as if `pip download` would have been executed at the point in time specified by maxDate.

This is ensured by putting pip behind a local proxy filtering the api responses from pypi.org to only contain files for which the release date is lower than the specified maxDate.

In other words, the proxy provides a snapshot-like view on pypi.org

The fetcher is reproducible without the need of specifying package versions or hashes. Any pip compatible requirement specifiers are allowed.

Here an example on how this fetcher can be used to build jupyterlab.
This environment, containing more than 40 python packages, can be described in less than 30 lines of nix code:
```nix
let
  pkgs = import <nixpkgs> {};
  python = pkgs.python38;
  downloaded = python.pkgs.fetchPythonRequirements {
    requirements = [
      "jupyterlab"
    ];
    maxDate = "2020-03";
    outputHash = "08h3a606kfijmm73h90dybi9pkldc4421ffxzvp47vw05ijrr2rj";
  };
  multiplePackages = python.pkgs.buildPythonPackage {
    name = "bunch-of-python-pkgs";
    format = "";
    src = downloaded;
    buildInputs = pkgs.pythonManylinuxPackages.manylinux1;
    nativeBuildInputs = [ pkgs.autoPatchelfHook python.pkgs.wheelUnpackHook ];
    unpackPhase = "mkdir dist && cp $src/* dist/";
    installPhase = ''
      mkdir -p "$out/${python.sitePackages}"
      export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
      ${python}/bin/python -m pip install ./dist/*.{whl,tar.gz,zip} --no-index --no-warn-script-location --prefix="$out" --no-cache $pipInstallFlags --ignore-installed
    '';
  };
in

python.withPackages (ps: [ multiplePackages ])

```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121425
base-commit: 4226837368068600e6afd11b5cbc6d586c7b5fa9
