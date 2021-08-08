From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchvision: added cudaSupport option
Date: Sun, 08 Aug 2021 10:59:04 +0000
Message-ID: <132917.rc684755837@nixpkgs.nixlore.dev>
In-Reply-To: <132917.patch.46676063acf3@nixpkgs.nixlore.dev>
References: <132917@nixpkgs.nixlore.dev> <132917.patch.46676063acf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132917#discussion_r684755837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -23,15 +34,20 @@ buildPythonPackage rec {
>      sha256 = "13j04ij0jmi58nhav1p69xrm8dg7jisg23268i3n6lnms37n02kc";
>    };
>  
> -  nativeBuildInputs = [ libpng ninja which ];
> +  nativeBuildInputs = [ libpng ninja which ] ++ lib.optional final_cudaSupport [ cudatoolkit_joined ];

```suggestion
  nativeBuildInputs = [ libpng ninja which ]
    ++ lib.optionals cudaSupport [ cudatoolkit_joined ];
```
