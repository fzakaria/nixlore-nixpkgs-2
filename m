From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Tue, 03 Jan 2023 13:55:19 +0000
Message-ID: <208379.c1369796545@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1369796545
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for adding the version, but it still does not work for me, how should it be possible to access it now?
In python I can use `(python3.withPackages ...).python.version` here neither `(...).julia.version` or directly `.version` do work (with the latest push).

Also I think in the long run it would make sense to have the ability to specify a python version and have some way to generate the `deps.jl` file.
For now it probably is ok to do it manually, in particular I needed to add
``` nix
  julia-python = (python3.withPackages (ps:
    with ps; [
      sympy # SymPy.jl
      jupyter # not strictly necessary but convenient for IJulia.jl
    ]));
  fixpkgs = pkg:
    if pkg.pname == "Conda" then pkg // {
      preBuild = ''
        conda_rootenv=$out/share/julia/conda/3
        mkdir -p $conda_rootenv
        echo "const ROOTENV = \"$conda_rootenv\"" > deps/deps.jl
        echo "const CONDA_EXE = \"$conda_rootenv/bin/conda\"" >> deps/deps.jl
      '';
    }
    else if pkg.pname == "PyCall" then pkg // {
      buildInputs = [ julia-python ];
      preBuild = ''
        echo 'const python = "${julia-python.interpreter}"' > deps/deps.jl
        echo "const libpython = \"$(${julia-python.interpreter} deps/find_libpython.py)\"" >> deps/deps.jl
        echo 'const pyprogramname = "${julia-python.interpreter}"' >> deps/deps.jl
        echo 'const pyversion_build = v"${julia-python.python.version}"' >> deps/deps.jl
        echo 'const PYTHONHOME = "${julia-python}"' >> deps/deps.jl

        echo 'const conda = false' >> deps/deps.jl
      '';
    }
    else if pkg.pname == "IJulia" then pkg // {
      preBuild = ''
        echo "const IJULIA_DEBUG = false" > deps/deps.jl
        echo "const JUPYTER = \"jupyter\"" >> deps/deps.jl
      '';
    }
    else pkg;
```
