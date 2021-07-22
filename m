From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] petsc, p4est: strict dependencies
Date: Thu, 22 Jul 2021 11:33:58 +0000
Message-ID: <130156.rc674715679@nixpkgs.nixlore.dev>
In-Reply-To: <130156.patch.b9839993d617@nixpkgs.nixlore.dev>
References: <130156@nixpkgs.nixlore.dev> <130156.patch.b9839993d617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130156#discussion_r674715679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/p4est-sc/default.nix b/pkgs/development/libraries/science/math/p4est-sc/default.nix
> @@ -22,11 +22,12 @@ stdenv.mkDerivation {
> [...]
>  
> +  strictDeps = true;
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
> -  propagatedBuildInputs = [ zlib ]
> -    ++ lib.optional mpiSupport mpi
> -    ++ lib.optional isOpenmpi openssh
> +  propagatedNativeBuildInputs =
> +    lib.optional mpiSupport mpi ++ lib.optional isOpenmpi openssh

```suggestion
  propagatedNativeBuildInputs = lib.optional mpiSupport mpi
    ++ lib.optional isOpenmpi openssh
```
