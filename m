From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 11 Apr 2023 13:47:11 +0000
Message-ID: <225513.c1503387993@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1503387993
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think as of now this approach does not work with PyCall (or PythonCall packages), trying to build for example 
```
`juliaWithPackages [ "SymPy" ]` fails because it cannot install 
┌ Info: Using the Python distribution in the Conda package by default.
└ To use a different Python version, set ENV["PYTHON"]="pythoncommand" and re-run Pkg.build("PyCall").
[ Info: Downloading miniconda installer ...
ERROR: LoadError: Could not resolve host: github.com while requesting https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Linux-x86_6>
Stacktrace: ...
```
for the previous PRs this could be fixed by adding a preBuild like 
`export PYTHONHOME="${julia-python}"` (where julia-python is a python with all necessary packages)
but I don't think this works in a simple way here, because we cannot override the depot (which is where we would need the preBuild environment setup.
