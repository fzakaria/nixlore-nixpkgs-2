From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: Enable loongarch64-linux
Date: Sun, 30 Apr 2023 09:38:03 +0000
Message-ID: <229073.rc1181198830@nixpkgs.nixlore.dev>
In-Reply-To: <229073.patch.c8f1166ce664@nixpkgs.nixlore.dev>
References: <229073@nixpkgs.nixlore.dev> <229073.patch.c8f1166ce664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229073#discussion_r1181198830
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -76,6 +76,13 @@ let
>        USE_OPENMP = true;
>      };
>  
> +    loongarch64-linux = {
> +      BINARY = 64;
> +      TARGET = setTarget "LOONGSONGENERIC";
> +      DYNAMIC_ARCH = setDynamicArch true;

```suggestion
      DYNAMIC_ARCH = setDynamicArch false;
```

And this fixes the build, finally.
