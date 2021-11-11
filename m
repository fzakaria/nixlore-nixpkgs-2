From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchaudio-bin: init at 0.9.1
Date: Thu, 11 Nov 2021 16:52:36 +0000
Message-ID: <139798.rc747663893@nixpkgs.nixlore.dev>
In-Reply-To: <139798.patch.a4db12d4b503@nixpkgs.nixlore.dev>
References: <139798@nixpkgs.nixlore.dev> <139798.patch.a4db12d4b503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139798#discussion_r747663893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  postFixup = let
> +    rpath = lib.makeLibraryPath [ stdenv.cc.cc.lib ];
> +  in ''
> +    # Note: after patchelf'ing, libcudart can still not be found. However, this should
> +    #       not be an issue, because PyTorch is loaded before torchvision and brings
> +    #       in the necessary symbols.
> +    patchelf --set-rpath "${rpath}:${pytorch-bin}/${python.sitePackages}/torch/lib:" \

```suggestion
  postFixup = ''
    # Note: after patchelf'ing, libcudart can still not be found. However, this should
    #       not be an issue, because PyTorch is loaded before torchvision and brings
    #       in the necessary symbols.
    patchelf --set-rpath "${lib.makeLibraryPath [ stdenv.cc.cc.lib }:${pytorch-bin}/${python.sitePackages}/torch/lib:" \
```
