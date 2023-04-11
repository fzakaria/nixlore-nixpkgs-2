From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 11 Apr 2023 20:41:48 +0000
Message-ID: <221652.rc1163308104@nixpkgs.nixlore.dev>
In-Reply-To: <221652.patch.937bc1c821cd@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev> <221652.patch.937bc1c821cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#discussion_r1163308104
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
> @@ -34,12 +42,14 @@ buildPythonPackage rec {
> [...]
> -    #       not be an issue, because PyTorch is loaded before torchvision and brings
> -    #       in the necessary symbols.
> -    patchelf --set-rpath "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}:${torch-bin}/${python.sitePackages}/torch/lib:" \
> -      "$out/${python.sitePackages}/torchaudio/_torchaudio.so"
> +  postFixup = let
> +    rpath = lib.makeLibraryPath [ stdenv.cc.cc.lib ];
> +  in ''
> +    find $out/${python.sitePackages}/torchaudio/lib -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do

We have `autoPatchelfHook` for exactly this kind of logic. It'll add libraries from `buildInputs` and things like `$out/lib` into runpaths of libraries and executables, depending on what they declare as `DT_NEEDED`
