From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Tue, 19 Dec 2023 16:30:35 +0000
Message-ID: <257780.rc1431663372@nixpkgs.nixlore.dev>
In-Reply-To: <257780.patch.ca777ffc27f7@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.patch.ca777ffc27f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1431663372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/generic.nix b/pkgs/applications/misc/blender/generic.nix
> @@ -0,0 +1,293 @@
> [...]
> +  nativeBuildInputs =
> +    [ cmake makeWrapper pythonPackages.wrapPython llvmPackages.llvm.dev
> +    ]
> +    ++ lib.optionals cudaSupport [
> +      addOpenGLRunpath
> +      cudaPackages.cuda_nvcc
> +    ]
> +    ++ lib.optionals waylandSupport [ pkg-config ];

```suggestion
  nativeBuildInputs = [
    cmake makeWrapper pythonPackages.wrapPython llvmPackages.llvm.dev
  ] ++ lib.optionals cudaSupport [
    addOpenGLRunpath
    cudaPackages.cuda_nvcc
  ] ++ lib.optionals waylandSupport [ pkg-config ];
```
lets make this a bit tidy
