From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 20:46:56 +0000
Message-ID: <172136.rc868444326@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc868302396@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc868302396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r868444326
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
> @@ -0,0 +1,187 @@
> [...]
> +
> +let cudatoolkit = cudaPackages.cudatoolkit;
> +
> +    cudaEnv = runCommand "mathematica-cuda" {} ''
> +      mkdir -p $out
> +      ${lndir}/bin/lndir ${cudatoolkit} $out
> +      ${lndir}/bin/lndir ${cudatoolkit.lib} $out
> +      ln -s ${addOpenGLRunpath.driverLink}/lib/libcuda.so $out/lib64

See [here](https://github.com/NixOS/nixpkgs/blob/4b327912654c6e6c7c044dff84724bc98d5c2483/pkgs/build-support/add-opengl-runpath/default.nix#L6)
