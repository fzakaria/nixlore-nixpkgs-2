From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytorch: disable building of tests
Date: Sun, 11 Apr 2021 11:18:05 +0000
Message-ID: <118964.rc611172437@nixpkgs.nixlore.dev>
In-Reply-To: <118964.patch.0603c25738ab@nixpkgs.nixlore.dev>
References: <118964@nixpkgs.nixlore.dev> <118964.patch.0603c25738ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118964#discussion_r611172437
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -160,16 +161,17 @@ in buildPythonPackage rec {
> [...]
>  
> -  BUILD_NAMEDTENSOR = true;
> -  BUILD_DOCS = buildDocs;
> +  BUILD_NAMEDTENSOR = setBool true;
> +  BUILD_DOCS = setBool buildDocs;
>  
> -  USE_MKL = blas.implementation == "mkl";
> +  # We only do an imports check, so do not build tests either.

```suggestion
  # We only do an imports check, so do not build tests either, as they are quite big and installed into outputs.
```
