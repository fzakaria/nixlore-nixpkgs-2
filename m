From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Wed, 03 Nov 2021 13:11:43 +0000
Message-ID: <144253.rc741921129@nixpkgs.nixlore.dev>
In-Reply-To: <144253.rc741332409@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.rc741332409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r741921129
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1749,6 +1749,8 @@ in {
>  
>    cozy = callPackage ../development/python-modules/cozy { };
>  
> +  cppe = toPythonModule (pkgs.cppe.override { enablePython = true; });

I've passed python explicitly, however the PySCF `pythonCatchConflictsPhase` now complains about duplicate dependencies in the closure (pybind, numpy, scipy, h5py and six), coming in directly as raw python packages, and wrapped into a python env (I think from `python.withPackages`). I'm now passing all Python packages directly, as nghttp2 does it [here](https://github.com/NixOS/nixpkgs/blob/b67e752c29f18a0ca5534a07661366d6a2c2e649/pkgs/development/libraries/nghttp2/default.nix#L12), and this reduces the conflicts to `pybind11`. But still there is the duplicate and I am not sure where this comes from. Any idea?
