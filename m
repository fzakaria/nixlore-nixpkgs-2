From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Tue, 03 Jan 2023 17:32:56 +0000
Message-ID: <208379.c1370043330@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1370043330
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `deps.jl`. If I include the following snippet in the `buildPhase`
```bash
    if [[ -f ./deps/build.jl ]]; then
      pushd deps
      julia -- build.jl
      popd
    fi
```
the `deps.jl` file is generated. with the following content
```julia
const ROOTENV = "/nix/store/vb5avfbixcljv6422qjyg1m9567jp8c0-julia-bin-1.8.3-Conda-1.7.0/share/julia/conda/3"
const MINICONDA_VERSION = "3"
const USE_MINIFORGE = true
const CONDA_EXE = "/nix/store/vb5avfbixcljv6422qjyg1m9567jp8c0-julia-bin-1.8.3-Conda-1.7.0/share/julia/conda/3/bin/conda"
```
and the build succeeds. You can change `ROOTENV` by defining `CONDA_JL_HOME` as in
```nix
    {
        pname = "Conda";
        version = "1.7.0";
        src = fetchurl {
            url = "https://pkg.julialang.org/package/8f4d0f93-b110-5947-807f-2305c1781a2d/6e47d11ea2776bc5627421d59cdcc1296c058071";
            name = "julia-bin-1.8.3-Conda-1.7.0.tar.gz";
            sha256 = "1e3ed90c6d374877db3245282ce1e25087e1dd496605801b5ae6483bac0ce528";
        };
        requiredJuliaPackages = [ JSON VersionParsing ];
        preBuild = "export CONDA_JL_HOME=/path/to/conda/env";
    }
```
Note that you'll also have to add a miniconda package otherwise it will download a version of it at the first use and error out because that conda will not find `/lib64/ld-linux-x86-64.so.2`.

I'll push the change later on.
