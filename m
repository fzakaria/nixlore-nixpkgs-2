From: "cstich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Thu, 29 Oct 2020 09:48:49 +0000
Message-ID: <91930.c718560595@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-718560595
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cmcaine I think this is quite doable. I would propose that we add a new package, [`julia-env` or similar](https://github.com/NixOS/nixpkgs/issues/70536#issuecomment-539146690), that is a "batteries included" build that contains system libraries for all common Julia packages. Would this approach work for BinaryBuilder? I haven't used this yet. If not, we could fall back to a FHSuserenv, but I'm reluctant to do so if at all avoidable as there are outstanding nix bugs ([ie this](https://github.com/NixOS/nix/issues/3597)) that create seg faults in some heavy data processing workflows.

On the [julia discourse](https://discourse.julialang.org/t/using-julia-with-nixos/35129/32) there was also the idea floated to patch `Artifact.jl` to patchelf dynamically loaded binary dependencies.
