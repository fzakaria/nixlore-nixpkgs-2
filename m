From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Sat, 04 Dec 2021 05:45:45 +0000
Message-ID: <148550.rc762389791@nixpkgs.nixlore.dev>
In-Reply-To: <148550.patch.26f71bc30665@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev> <148550.patch.26f71bc30665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#discussion_r762389791
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,142 +1,143 @@
> [...]
> +      --replace '${"$"}{LIBDIR}/python' ${python3} \
> +      --replace '${"$"}{LIBDIR}/opencollada' ${opencollada} \
> +      --replace '${"$"}{PYTHON_LIBPATH}/site-packages/numpy' ${numpyPath}/numpy
> +  ''
> +  + lib.optionalString stdenv.isLinux ''
> +    substituteInPlace extern/clew/src/clew.c \
> +      --replace '"libOpenCL.so"' '"${ocl-icd}/lib/libOpenCL.so"'
> +  '';

```suggestion
  '';
```
