From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Theano: don't reference nvidia_x11
Date: Wed, 22 Sep 2021 12:32:55 +0000
Message-ID: <138875.rc713892966@nixpkgs.nixlore.dev>
In-Reply-To: <138875.patch.11bf0ac25ba3@nixpkgs.nixlore.dev>
References: <138875@nixpkgs.nixlore.dev> <138875.patch.11bf0ac25ba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138875#discussion_r713892966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libgpuarray/default.nix b/pkgs/development/python-modules/libgpuarray/default.nix
> @@ -33,7 +33,7 @@ buildPythonPackage rec {
>  
>    libraryPath = lib.makeLibraryPath (
>      []
> -    ++ lib.optionals cudaSupport [ cudatoolkit.lib cudatoolkit.out nvidia_x11 ]
> +    ++ lib.optionals cudaSupport [ cudatoolkit.lib cudatoolkit.out ]

```suggestion
    lib.optionals cudaSupport [ cudatoolkit.lib cudatoolkit.out ]
```
