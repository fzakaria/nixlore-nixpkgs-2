From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 10 Jul 2023 09:14:50 +0000
Message-ID: <225513.c1628561081@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1628561081
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just pushed a commit that does this, could you perhaps verify the fix works @fedeinthemix ?

I've checked it and it works.

However, I tried another set of packages and I get a new error related to package versions. `Pkg` by default selects a set of packages that satisfy all requirements, but here it seems to only try the latest
```nix
nix shell --impure --expr 'with import ./. {}; julia.withPackages ["Plots" "Revise" "JSON3" "DifferentialEquations"]'
error: builder for '/nix/store/c9rkdrw3sddg0sp8bvqfs83wfzsmb0in-julia-package-closure.yml.drv' failed with exit code 1;
       last 10 log lines:
       >  [4] simplify_graph! (repeats 2 times)
       >    @ /nix/store/z4kl6hhkkmckz1spyl6a2saj047gnpmf-julia-1.9.1/share/julia/stdlib/v1.9/Pkg/src/Resolve/graphtype.jl:1532 [inlined]
       >  [5] resolve_versions!(env::Pkg.Types.EnvCache, registries::Vector{Pkg.Registry.RegistryInstance}, pkgs::Vector{PackageSpec}, julia_version::VersionNumber, installed_only::Bool)
       >    @ Pkg.Operations /nix/store/z4kl6hhkkmckz1spyl6a2saj047gnpmf-julia-1.9.1/share/julia/stdlib/v1.9/Pkg/src/Operations.jl:408
       >  [6] targeted_resolve(env::Pkg.Types.EnvCache, registries::Vector{Pkg.Registry.RegistryInstance}, pkgs::Vector{PackageSpec}, preserve::Pkg.Types.PreserveLevel, julia_version::VersionNumber)
       >    @ Pkg.Operations /nix/store/z4kl6hhkkmckz1spyl6a2saj047gnpmf-julia-1.9.1/share/julia/stdlib/v1.9/Pkg/src/Operations.jl:1356
       >  [7] _resolve(io::Base.TTY, env::Pkg.Types.EnvCache, registries::Vector{Pkg.Registry.RegistryInstance}, pkgs::Vector{PackageSpec}, preserve::Pkg.Types.PreserveLevel, julia_version::VersionNumber)
       >    @ Pkg.Operations /nix/store/z4kl6hhkkmckz1spyl6a2saj047gnpmf-julia-1.9.1/share/julia/stdlib/v1.9/Pkg/src/Operations.jl:1368
       >  [8] top-level scope
       >    @ none:74
       For full logs, run 'nix log /nix/store/c9rkdrw3sddg0sp8bvqfs83wfzsmb0in-julia-package-closure.yml.drv'.
error: 1 dependencies of derivation '/nix/store/rf19y0370gryp1wdls1xxc1gcbbndmh9-julia-sources.nix.drv' failed to build
(use '--show-trace' to show detailed location information)
```
