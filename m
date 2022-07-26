From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-headers: 2021.06.30 -> 2022.05.18
Date: Tue, 26 Jul 2022 09:04:55 +0000
Message-ID: <182909.rc929713476@nixpkgs.nixlore.dev>
In-Reply-To: <182909.rc929669117@nixpkgs.nixlore.dev>
References: <182909@nixpkgs.nixlore.dev> <182909.rc929669117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182909#discussion_r929713476
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencl-headers/default.nix b/pkgs/development/libraries/opencl-headers/default.nix
> @@ -1,21 +1,24 @@
> [...]
> -  installPhase = ''
> -    mkdir -p $out/include/CL
> -    cp CL/* $out/include/CL
> -  '';
> +  nativeBuildInputs = [ cmake ];
> +
> +  patches = [
> +    ./fix-cmakelists-darwin.patch

I updated the commit with your patch and a second patch (on top of your patch) fixing the install paths. I've also added the `lib.optionals stdenv.isDarwin` to the patches.

```
$  tree result
result
├── include
│   ├── CL
│   │   ├── cl.h
│   │   ├── cl_d3d10.h
│   │   ├── cl_d3d11.h
│   │   ├── cl_dx9_media_sharing.h
│   │   ├── cl_dx9_media_sharing_intel.h
│   │   ├── cl_egl.h
│   │   ├── cl_ext.h
│   │   ├── cl_ext_intel.h
│   │   ├── cl_gl.h
│   │   ├── cl_gl_ext.h
│   │   ├── cl_half.h
│   │   ├── cl_icd.h
│   │   ├── cl_layer.h
│   │   ├── cl_platform.h
│   │   ├── cl_va_api_media_sharing_intel.h
│   │   ├── cl_version.h
│   │   └── opencl.h
│   └── OpenCL -> CL
└── share
    └── cmake
        └── OpenCLHeaders
            ├── OpenCLHeadersConfig.cmake
            ├── OpenCLHeadersConfigVersion.cmake
            └── OpenCLHeadersTargets.cmake
```

(I built it on `master`, though, since staging makes me rebuild a ton of dependencies).

Now it's really too late.
