From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 21:54:48 +0000
Message-ID: <172136.rc868507406@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc868302074@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc868302074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r868507406
X-GitHub-Login: herberteuler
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

I have changed to use the redist packages. But there is indeed a drawback of this change: it requires CUDA >= 11.4. I hope when someone needs an older version, they can generate the packages themselves.
