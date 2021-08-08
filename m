From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchvision: added cudaSupport option
Date: Sun, 08 Aug 2021 10:59:17 +0000
Message-ID: <132917.rc684755867@nixpkgs.nixlore.dev>
In-Reply-To: <132917.patch.46676063acf3@nixpkgs.nixlore.dev>
References: <132917@nixpkgs.nixlore.dev> <132917.patch.46676063acf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132917#discussion_r684755867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -23,15 +34,20 @@ buildPythonPackage rec {
> [...]
> -  nativeBuildInputs = [ libpng ninja which ];
> +  nativeBuildInputs = [ libpng ninja which ] ++ lib.optional final_cudaSupport [ cudatoolkit_joined ];
>  
>    TORCHVISION_INCLUDE = "${libjpeg_turbo.dev}/include/";
>    TORCHVISION_LIBRARY = "${libjpeg_turbo}/lib/";
>  
> -  buildInputs = [ libjpeg_turbo libpng ];
> +  buildInputs = [ libjpeg_turbo libpng ] ++ lib.optional final_cudaSupport [ cudnn ];

```suggestion
  buildInputs = [ libjpeg_turbo libpng ]
    ++ lib.optionals cudaSupport [ cudnn ];
```
