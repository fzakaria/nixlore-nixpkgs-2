From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Tue, 03 Jan 2023 10:20:49 +0000
Message-ID: <208379.c1369599923@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1369599923
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally it seems like Conda does not build, I think this needs a more elaborate workaround, as simply making a python with necessary packages available still leads to failiures 
```

@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/klmhiq8kb67p6h4ndyq2c9kqb2pwqgy7-julia-bin-1.8.3-Conda-1.7.0.tar.gz
source root is /build/Conda
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "buildPhase" }
building
ERROR: LoadError: Conda is not properly configured.  Run Pkg.build("Conda") before importing the Conda module.
Stacktrace:
 [1] error(s::String)
   @ Base ./error.jl:35
 [2] top-level scope
   @ /nix/store/j5693zd4r7gpdyw2kh9vb8n00xyz3blc-julia-bin-1.8.3-Conda-1.7.0/share/julia/packages/Conda/src/Conda.jl:26
 [3] include
   @ ./Base.jl:419 [inlined]
 [4] include_package_for_output(pkg::Base.PkgId, input::String, depot_path::Vector{String}, dl_load_path::Vector{String}, load_path::Vector{String}, concrete_>
   @ Base ./loading.jl:1554
 [5] top-level scope
   @ stdin:1
in expression starting at /nix/store/j5693zd4r7gpdyw2kh9vb8n00xyz3blc-julia-bin-1.8.3-Conda-1.7.0/share/julia/packages/Conda/src/Conda.jl:1
in expression starting at stdin:1
ERROR: Failed to precompile Conda [8f4d0f93-b110-5947-807f-2305c1781a2d] to /nix/store/j5693zd4r7gpdyw2kh9vb8n00xyz3blc-julia-bin-1.8.3-Conda-1.7.0/share/juli>
Stacktrace:
 [1] error(s::String)
   @ Base ./error.jl:35
 [2] compilecache(pkg::Base.PkgId, path::String, internal_stderr::IO, internal_stdout::IO, keep_loaded_modules::Bool)
   @ Base ./loading.jl:1707
 [3] compilecache
   @ ./loading.jl:1651 [inlined]
 [4] _require(pkg::Base.PkgId)
   @ Base ./loading.jl:1337
 [5] _require_prelocked(uuidkey::Base.PkgId)
   @ Base ./loading.jl:1200
 [6] macro expansion
   @ ./loading.jl:1180 [inlined]
 [7] macro expansion
   @ ./lock.jl:223 [inlined]
 [8] require(into::Module, mod::Symbol)
   @ Base ./loading.jl:1144

```

where I already tryed adding
```
let  julia-python = python3.withPackages (ps:
    with ps; [
      sympy jupyter
    ]);
in ...
        pname = "Conda";
        ...
        buildInputs = [ julia-python ];
        preBuild = ''
        export PYTHONPATH="${julia-python}/${julia-python.sitePackages}"
        export PYTHON="${julia-python.interpreter}"
        '';
...
```

just for clarity: I install SymPy and IJulia not Conda directly.
