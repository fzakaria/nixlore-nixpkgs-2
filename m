From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Tue, 03 Jan 2023 11:16:24 +0000
Message-ID: <208379.c1369650653@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1369650653
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the `Conda` failure: I'm not familiar with it, but looking into `Conda.jl` I see at the top
```julia
const deps_file = joinpath(dirname(@__FILE__), "..", "deps", "deps.jl")

if isfile(deps_file)
    # Includes definition for ROOTENV, and MINICONDA_VERSION
    include(deps_file)
else
    error("Conda is not properly configured.  Run Pkg.build(\"Conda\") before importing the Conda module.")
end
```
but the only file in `../deps` is `build.jl`
```bash
$ ls ../deps/
build.jl
```
which is called the first time use use the package. Looking into the latter it looks like it computes dependencies on the fly. I guess this package needs some patching... Maybe just adding `deps.jl` with the content as at the end of `build.jl` and the extra dependencies is enough.
