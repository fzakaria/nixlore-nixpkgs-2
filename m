From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-bin: 1.9.1 -> 1.10.0
Date: Thu, 11 Nov 2021 12:24:22 +0000
Message-ID: <143525.rc747455862@nixpkgs.nixlore.dev>
In-Reply-To: <143525.patch.4d8d026e15e2@nixpkgs.nixlore.dev>
References: <143525@nixpkgs.nixlore.dev> <143525.patch.4d8d026e15e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143525#discussion_r747455862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
> @@ -0,0 +1,64 @@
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
    patchelf --set-rpath "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}:${pytorch-bin}/${python.sitePackages}/torch/lib:" \
```
We could also do it like this. Not that important.
