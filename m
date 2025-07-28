From: "Paolumaya" <Paolumaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 28 Jul 2025 16:13:24 +0000
Message-ID: <216245.c3127976903@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3127976903
X-GitHub-Login: Paolumaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have an intel CPU, and encounter the same issue that howdy will freeze after several times of authentication.
> 
> After some investigation, I found that for me, this is the problem of dlib that howdy is based on. Dlib will use OpenBLAS and OpenMP when using CPU, but some reports suggest that they may have some thread safety issues (like this [OpenMathLib/OpenBLAS#4033](https://github.com/OpenMathLib/OpenBLAS/issues/4033)).
> 
> What I tried is to set `export OMP_NUM_THREADS=1` before running the `howdy test` or other python commands, to force the OpenMP to use a single thread, and howdy will not freeze anymore for me. But I'm not sure if I understand the issue correctly and if this works for anyone. For people who may want to try this, here is a minimal overlay:
> 
> ```nix
> howdy = pkgs-howdy.howdy.overrideAttrs (old:
> let
>   pyEnv = pkgs-howdy.python3.withPackages (p: [
>     p.dlib
>     p.elevate
>     p.face-recognition.override
>     p.keyboard
>     (p.opencv4.override { enableGtk3 = true; })
>     p.pycairo
>     p.pygobject3
>   ]);
>   wrappedPy = super.writeShellScriptBin "python-howdy-wrapper" ''
>     export OMP_NUM_THREADS=1
>     exec ${pyEnv.interpreter} "$@"
>   '';
> in
> {
>   mesonFlags = old.mesonFlags ++ [
>     "-Dpython_path=${wrappedPy}/bin/python-howdy-wrapper"
>   ];
> });
> ```

I can confirm that this patch works on my AMD-powered 2-in-1 as well.
