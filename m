From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 18:27:50 +0000
Message-ID: <172136.rc868302074@nixpkgs.nixlore.dev>
In-Reply-To: <172136.patch.df3b41bb2ee7@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.patch.df3b41bb2ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r868302074
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
> @@ -0,0 +1,187 @@
> [...]
> +, xorg
> +, zlib
> +, lang ? "en"
> +, cudaSupport ? false
> +, cudaPackages ? null
> +}:
> +
> +let cudatoolkit = cudaPackages.cudatoolkit;

We're currently in the process of migrating everyone off of cudatoolkit and onto the individual "redist" packages, eg. `cudaPackages.cuda_cudart`, etc. Would you mind taking a stab at using those? You can recreate the same experience as `cudatoolkit` by `symlinkJoin`ing the individual packages together.

Feel free to reach out to @NixOS/cuda-maintainers if you need assistance!
