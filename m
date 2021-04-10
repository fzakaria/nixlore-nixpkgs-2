From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: install with python3Packages.requests, fixes #97250
Date: Sat, 10 Apr 2021 14:33:01 +0000
Message-ID: <118987.rc611051926@nixpkgs.nixlore.dev>
In-Reply-To: <118987.patch.5f0592acd8ff@nixpkgs.nixlore.dev>
References: <118987@nixpkgs.nixlore.dev> <118987.patch.5f0592acd8ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118987#discussion_r611051926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -35,7 +35,9 @@ stdenv.mkDerivation rec {
>  
>    patches = lib.optional stdenv.isDarwin ./darwin.patch;
>  
> -  nativeBuildInputs = [ cmake makeWrapper ] ++ optional cudaSupport addOpenGLRunpath;
> +  nativeBuildInputs =
> +    [ cmake makeWrapper python3Packages.wrapPython ]
> +    ++ optional cudaSupport addOpenGLRunpath;

```suggestion
    ++ optionals cudaSupport [ addOpenGLRunpath ];
```
