From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Sat, 12 Aug 2023 01:12:54 +0000
Message-ID: <225513.c1675592014@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1675592014
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm excited to have a `julia` option in `nixpkgs` and have been following this from the sidelines on and off for a bit.  Playing around with this a very little bit I've noticed that although this works with many packages, it doesn't work with some. `julia.withPackages [ "Plots" ]` works fine, but `julia.withPacakges[ "DifferentialEquations" ]` doesn't for example.

This is the error log from trying to build with differential equations.  It looks like something to do with your pinned registry maybe?
```
Resolving Julia packages with the following inputs
Julia: /nix/store/z4kl6hhkkmckz1spyl6a2saj047gnpmf-julia-1.9.1
Registry: /nix/store/ch5cz12rin0500am2qxhqkh3sygqn1k6-source
     Copying registry from `/nix/store/ch5cz12rin0500am2qxhqkh3sygqn1k6-source`
      Copied registry `General` to `~/.julia/registries/General`
Resolving packages: DifferentialEquations
Package overrides:
Dict{String, String}()
   Resolving package versions...
Found weak dependencies: Any["MonteCarloMeasurements", "CUDA", "IntervalSets", "MPI", "KrylovKit", "Measurements", "GeneralizedGenerated", "ReverseDiff", "InverseFunctions", "IterativeSolvers>
   Resolving package versions...
ERROR: Unsatisfiable requirements detected for package StatsBase [2913bbd2]:
 StatsBase [2913bbd2] log:
 ├─possible versions are: 0.24.0-0.34.0 or uninstalled
 ├─restricted to versions 0.34.0 by an explicit requirement, leaving only versions: 0.34.0
 └─restricted by compatibility requirements with MonteCarloMeasurements [0987c9cc] to versions: [0.29.0-0.30.0, 0.32.0-0.33.22] — no versions left
   └─MonteCarloMeasurements [0987c9cc] log:
     ├─possible versions are: 0.1.0-1.1.4 or uninstalled
     ├─restricted to versions * by an explicit requirement, leaving only versions: 0.1.0-1.1.4
     └─restricted by compatibility requirements with Distributions [31c24e10] to versions: 0.10.3-1.1.4 or uninstalled, leaving only versions: 0.10.3-1.1.4
       └─Distributions [31c24e10] log:
         ├─possible versions are: 0.16.0-0.25.95 or uninstalled
         └─restricted to versions 0.25.95 by an explicit requirement, leaving only versions: 0.25.95
Stacktrace:
 [1] propagate_constraints!(graph::Pkg.Resolve.Graph, sources::Set{Int64}; log_events::Bool)
   @ Pkg.Resolve /nix/store/z4kl6hhkkmckz1spyl6a2saj047gnpmf-julia-1.9.1/share/julia/stdlib/v1.9/Pkg/src/Resolve/graphtype.jl:1072
 [2] propagate_constraints! (repeats 2 times)
   @ /nix/store/z4kl6hhkkmckz1spyl6a2saj047gnpmf-julia-1.9.1/share/julia/stdlib/v1.9/Pkg/src/Resolve/graphtype.jl:1008 [inlined]
 [3] simplify_graph!(graph::Pkg.Resolve.Graph, sources::Set{Int64}; clean_graph::Bool)
   @ Pkg.Resolve /nix/store/z4kl6hhkkmckz1spyl6a2saj047gnpmf-julia-1.9.1/share/julia/stdlib/v1.9/Pkg/src/Resolve/graphtype.jl:1533
 [4] simplify_graph! (repeats 2 times)
   @ /nix/store/z4kl6hhkkmckz1spyl6a2saj047gnpmf-julia-1.9.1/share/julia/stdlib/v1.9/Pkg/src/Resolve/graphtype.jl:1532 [inlined]
 [5] resolve_versions!(env::Pkg.Types.EnvCache, registries::Vector{Pkg.Registry.RegistryInstance}, pkgs::Vector{PackageSpec}, julia_version::VersionNumber, installed_only::Bool)
   @ Pkg.Operations /nix/store/z4kl6hhkkmckz1spyl6a2saj047gnpmf-julia-1.9.1/share/julia/stdlib/v1.9/Pkg/src/Operations.jl:408
 [6] targeted_resolve(env::Pkg.Types.EnvCache, registries::Vector{Pkg.Registry.RegistryInstance}, pkgs::Vector{PackageSpec}, preserve::Pkg.Types.PreserveLevel, julia_version::VersionNumber)
   @ Pkg.Operations /nix/store/z4kl6hhkkmckz1spyl6a2saj047gnpmf-julia-1.9.1/share/julia/stdlib/v1.9/Pkg/src/Operations.jl:1356
 [7] _resolve(io::Base.TTY, env::Pkg.Types.EnvCache, registries::Vector{Pkg.Registry.RegistryInstance}, pkgs::Vector{PackageSpec}, preserve::Pkg.Types.PreserveLevel, julia_version::VersionNum>
   @ Pkg.Operations /nix/store/z4kl6hhkkmckz1spyl6a2saj047gnpmf-julia-1.9.1/share/julia/stdlib/v1.9/Pkg/src/Operations.jl:1368
 [8] top-level scope
   @ none:74
```
Any idea what's going on?  Appreciate your work on this.
