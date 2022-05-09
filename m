From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 20:50:37 +0000
Message-ID: <172136.rc868448008@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc868304788@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc868304788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r868448008
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32926,10 +32926,29 @@ with pkgs;
> [...]
> +  mathematica = callPackage ../applications/science/math/mathematica {
> +    inherit callPackage;
> +  };
> +
> +  mathematica-cuda = callPackage ../applications/science/math/mathematica {
> +    inherit callPackage;
> +    cudaSupport = true;
> +    cudaPackages = cudaPackages;

I assume you mean `cudaPackages = cudaPackages`. @SuperSandro2000 mentioned this too. I see the point now. Fixed.
