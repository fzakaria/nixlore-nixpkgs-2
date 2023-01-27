From: "fluffynukeit" <fluffynukeit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.withPackages doesn't work when embedding python in C
Date: Fri, 27 Jan 2023 18:59:35 +0000
Message-ID: <108434.c1406949593@nixpkgs.nixlore.dev>
In-Reply-To: <108434@nixpkgs.nixlore.dev>
References: <108434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108434#issuecomment-1406949593
X-GitHub-Login: fluffynukeit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, investigated this problem quite intently in the last day or so.  It has been a thorn in my side as I have packaged multiple derivations for personal use that use libpython under the hood, and have always had to resort to dumping the entirety of the module paths into PYTHONPATH, sometimes resorting to invoking python, querying sys.path to build the PYTHONPATH.  Here are some of my notes for nixpkgs revision [`a59dda9`](https://github.com/NixOS/nixpkgs/commit/a59dda942cbe3d40c1ae424d4d8a6db715cac0d5).

The general problem is that python applications invoked using the python interpreter have logic that automatically identifies an appropriate value for PYTHONHOME, but this logic apparently is skipped when embedding python.  Without a correct PYTHONHOME, the rest of the nix python infrastructure falls apart.

Consult: https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/interpreters/python

General note: the situation overall is complicated by ambiguity between what the normal initialization sequence is for the standard cpython interpreter compared to the libpython library.

The custom python environments in nix are achieved with the combination of `python.buildEnv` (called by `withPackages` under the hood) and a special `sitecustomize.py`.  For a program with embedded python to use a nix python environment, that program must be exposed to both of these things.

To expose a program to `python.buildEnv/withPackages`, you must include that program in the list of packages or `extraLibs` in the case of `python.buildEnv`.  Because these functions will automatically filter out derivations that are not created with "buildPythonPackage" and a matching python version, you have to trick them into thinking the program is a python module using [toPythonModule](https://github.com/NixOS/nixpkgs/blob/c11e244d6e4f84f45b7f86b1396757063b4d8ab5/pkgs/development/interpreters/python/python-packages-base.nix#L59).  This will trigger `python.buildEnv` to identify and wrap the program (which must be in the bin directory of its store location) with [the appropriate environment variables](https://github.com/NixOS/nixpkgs/blob/acf922380b95da8ae3dc4ed073fe831972b3d6cd/pkgs/development/interpreters/python/wrapper.nix#L45) that are intended to be used by [sitecustomize.py](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/sitecustomize.py).

Python's `sys.path` [initialization sequence](https://docs.python.org/3/library/sys_path_init.html) indicates "home" is automatically identified when invoking the python interpreter executable.  With home identified, appropriate default python search paths are added, one of which will include `site-packages`, which in nix contains the `sitecustomize.py` file needed for configuring python to use the nix python environment.  But, in the case of the embedded python library libpython, the automatic identification of `home` is skipped or wrong or messed up by environment symlinks.  If home isn't right, then site-packages isn't right, and nix's sitecustomize.py file is not on the python search path, so it can't be imported as part of the standard python sys.path initialization sequence, and the paths cannot be nixified.

So a workaround looks like the below.  It's not the same as @nbren12 's demonstration case because the final executable has to be wrapped.  In this case, my situation was more complicated because I have to use postgresql.withPackages as well as python.withPackages.
```
# Build multicorn python package.  This includes multicorn.so, which uses libpython.so.
multicorn = python.pkgs.buildPythonPackage { <removed for brevity >}

# Build a postgresql environment using multicorn.  This derivation has multicorn's python module nix ID flags removed
# because they are not propagated.
postgres-env = postgresql.withPackages(ps: [multicorn]);

# Make a python environment that includes a derivation not built with buildPythonPackage.  Need to use
# toPythonModule to trick withPackages into using it.
postgres-with-python-basic = python.withPackages(ps: [(ps.toPythonModule postgres-env)]); 

# Override makeWrapperArgs to explicitly set PYTHONHOME.  (I was unable to figure out the right syntax
# for doing this in one step without the intermediate derivation.)
postgres-with-python = postgres-with-python-basic.override {
        makeWrapperArgs = ["--set PYTHONHOME $out"];  # I think this could be added to python.buildEnv without side effects.
};
```
One thing I think is advantageous about this approach is that the embedded python environment used by the program is not part of the program's buildInputs, so changing the embedded python environment does not trigger a rebuild of the application.
