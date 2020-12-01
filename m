From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Editable install with poetry
Date: Tue, 01 Dec 2020 16:06:10 +0000
Message-ID: <105593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105593
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It's something that is driving me a bit crazy is that pip can't do editable install from a poetry project (with a pyproject.toml) as shown in https://github.com/python-poetry/poetry/issues/34 (and concerns me at https://github.com/nix-community/poetry2nix/issues/159).

In the first link it is explained how to generate a setup.py from a pyproject.toml (good, I dont need to duplicate the project description) via `poetry build --format sdist && tar --wildcards -xvf dist/*.tar.gz -O '*/setup.py' > setup.py `.

What I've tried to do is a shell.nix with:
```
  myApp = poetry.mkPoetryApplication {
      ...
  };

  myAppHacked = myApp.overrideAttrs {
    buildInputs = [
      pkgs.python3Packages.pipInstallHook
    ];
```
but then I get
```
Traceback (most recent call last):
  File "/run/user/1000/tmp.IYeEKG54cK/bin/mptcpanalyzer", line 33, in <module>
    sys.exit(load_entry_point('mptcpanalyzer', 'console_scripts', 'mptcpanalyzer')())
  File "/run/user/1000/tmp.IYeEKG54cK/bin/mptcpanalyzer", line 22, in importlib_load_entry_point
    for entry_point in distribution(dist_name).entry_points
  File "/nix/store/5aq2ix4vmk8bxs20ddqi48vc4bnk8zr5-python3-3.8.6/lib/python3.8/importlib/metadata.py", line 504, in distribution
    return Distribution.from_name(distribution_name)
  File "/nix/store/5aq2ix4vmk8bxs20ddqi48vc4bnk8zr5-python3-3.8.6/lib/python3.8/importlib/metadata.py", line 177, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: mptcpanalyzer
```
There are various things that could be improved but I wonder if that's an ok direction or if some else (  @FRidh  ?) had something working.

(I just saw there was a `format = "pyproject";` but Ideally I would like to be able to reuse myApp and not have to rewrite another derivation with buildPythonPackage. ?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105593
