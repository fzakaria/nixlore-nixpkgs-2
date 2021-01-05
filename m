From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add scipy and pyyaml to FreeCAD, fix vtk8 build on gcc10
Date: Tue, 05 Jan 2021 19:32:43 +0000
Message-ID: <108424.rc552148297@nixpkgs.nixlore.dev>
In-Reply-To: <108424.patch.7305c0af96b4@nixpkgs.nixlore.dev>
References: <108424@nixpkgs.nixlore.dev> <108424.patch.7305c0af96b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108424#discussion_r552148297
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/8.x.nix b/pkgs/development/libraries/vtk/8.x.nix
> @@ -5,5 +5,11 @@ import ./generic.nix {
>    patchesToFetch = [{
>     url = "https://gitlab.kitware.com/vtk/vtk/-/commit/257b9d7b18d5f3db3fe099dc18f230e23f7dfbab.diff";
>     sha256 = "0qdahp4f4gcaznr28j06d5fyxiis774ys0p335aazf7h51zb8rzy";
> -  }];
> +  }
> +  {
> +    meta.description = "Fix compiling with gcc-10+";

Congrats on your first PR!
Note that the meta.description is something that should be used to describe a package as opposed to a patch for a package. You can drop that line.
