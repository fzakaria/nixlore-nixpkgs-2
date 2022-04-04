From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 02:23:49 +0000
Message-ID: <167016.rc841325463@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841325463
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -0,0 +1,142 @@
> [...]
> +    '';
> +    autoPatchelfIgnoreMissingDeps = true;
> +  });
> +
> +  libcusolver = final.addBuildInputs prev.libcusolver [
> +    prev.libcublas
> +  ];
> +

```suggestion
  cuda_nvprof = prev.cuda_nvprof.overrideAttrs (oldAttrs: {
    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.addOpenGLRunpath ];
    buildInputs = oldAttrs.buildInputs ++ [
      prev.cuda_cupti
    ];
    postFixup = ''
      addOpenGLRunpath --force-rpath {$out,$lib}/lib/lib*.so
    '';
    autoPatchelfIgnoreMissingDeps = true;
  });

```
