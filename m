From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 26 Oct 2023 08:20:52 +0000
Message-ID: <257780.rc1372775270@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1372775270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/derivation.nix b/pkgs/applications/misc/blender/derivation.nix
> @@ -0,0 +1,280 @@
> [...]
> +  patches = [
> +    ./draco-p1.patch
> +  ] ++ lib.optional stdenv.isDarwin ./darwin.patch;
> +
> +  nativeBuildInputs =
> +    [ cmake makeWrapper pythonPackages.wrapPython llvmPackages.llvm.dev
> +    ]
> +    ++ lib.optionals cudaSupport [ addOpenGLRunpath ]

```suggestion
  nativeBuildInputs = [
    cmake
    makeWrapper
    pythonPackages.wrapPython
    llvmPackages.llvm.dev
  ] ++ lib.optionals cudaSupport [ addOpenGLRunpath ]
```
if we are refactoring we might as well use consistent one per line style
