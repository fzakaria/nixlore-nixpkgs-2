From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Sun, 03 Apr 2022 23:57:47 +0000
Message-ID: <167016.rc841297550@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841297550
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -0,0 +1,142 @@
> [...]
> +  
> +  addBuildInputs = drv: buildInputs: drv.overrideAttrs (oldAttrs: {
> +    buildInputs = (oldAttrs.buildInputs or []) ++ buildInputs;
> +  });
> +
> +in cudaToolkitRedistPackages // {
> +
> +  inherit addBuildInputs cudatoolkit pkgs;

`cudatoolkit` would become the legacy way of doing things I assume? We would work on transitioning everyone to the redist packages?
