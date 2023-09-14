From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Thu, 14 Sep 2023 17:30:53 +0000
Message-ID: <249259.rc1326309068@nixpkgs.nixlore.dev>
In-Reply-To: <249259.patch.b0bd1943b329@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev> <249259.patch.b0bd1943b329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#discussion_r1326309068
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -52,15 +52,15 @@
> [...]
>  assert cudaSupport -> stdenv.isLinux;
>  assert cudaSupport -> (cudaPackages.cudaMajorVersion == "11");
>  
>  # confirm that cudatoolkits are sync'd across dependencies
> -assert !(MPISupport && cudaSupport) || mpi.cudatoolkit == cudatoolkit;
> -assert !cudaSupport || magma.cudaPackages.cudatoolkit == cudatoolkit;
> +assert !(MPISupport && cudaSupport) || mpi.cudatoolkit == cudaPackages.cudatoolkit;
> +assert !cudaSupport || magma.cudaPackages.cudaVersion == cudaPackages.cudaVersion;

This is a different behaviour though, it's a weaker constraint compared to `a.cudatoolkit == b.cudatoolkit`: the original check was to ensure that overlays have been applied consistently (one could apply overrides to `a` and not to `b`, which would result in having two cudatoolkits in the build closure). We might want to consider: 1) replacing the check with `a.cudaPackages == b.cudaPackages` (I'm not sure what is the complexity of such test), 2) adding a comment, explaining why the test is there, 3) moving the test to the `meta.broken` so the end user may override it, 4) perhaps even dropping the test altogether?

Note that this test is ad hoc and doesn't guarantee that conflicting cuda components don't end up in the closure some other way. If later we want to ensure that doesn't happen, we might try handle this at the setup hook level
