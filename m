From: "Alan01252" <Alan01252@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Sun, 06 Aug 2023 17:38:17 +0000
Message-ID: <188719.c1666930214@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1666930214
X-GitHub-Login: Alan01252
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had real trouble getting this working ( I'm a nix noob ) but this flake appears to work and I was able to run yolov8 images using the ultralytics python package so thought I'd post here incase someone can fix/improve/find it useful.
I'm sure I'm duplicating args that I shouldn't but I'm posting this "as-is" warts and all as it's what's working..
```
{
  description = "A flake for libedgetpu";


  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  inputs.poetry2nix = {
      url = "github:nix-community/poetry2nix";
inputs.nixpkgs.follows = "nixpkgs";
    };


  outputs = { self, nixpkgs, poetry2nix }:

    let
      overlay1 = final: prev: {
      flatbuffers = prev.flatbuffers.overrideAttrs (oldAttrs: {
        version = "1.12.0";
          NIX_CFLAGS_COMPILE = "-Wno-error=class-memaccess -Wno-error=maybe-uninitialized";
cmakeFlags = oldAttrs.cmakeFlags or [] ++ ["-DFLATBUFFERS_BUILD_SHAREDLIB=ON"];
        NIX_CXXSTDLIB_COMPILE = "-std=c++17";
        configureFlags = oldAttrs.configureFlags or [] ++ ["--enable-shared"];
        src = final.fetchFromGitHub {
          owner = "google";
          repo = "flatbuffers";
          rev = "v1.12.0";
          sha256 = "sha256-L1B5Y/c897Jg9fGwT2J3+vaXsZ+lfXnskp8Gto1p/Tg=";
        };
    });
    };

    overlay2 = final: prev: {
     abseil-cpp = prev.abseil-cpp.overrideAttrs (oldAttrs: {
        NIX_CXXSTDLIB_COMPILE = "-std=c++17";
        cmakeFlags = [
          "-DBUILD_SHARED_LIBS=ON"
          "-DBUILD_TESTING=OFF"
        ];
      });
    };
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;

      pkgs = import nixpkgs {
        system = "x86_64-linux";
        overlays = [ overlay1 overlay2 ];
      };

   in {


    packages.x86_64-linux.libedgetpu = with pkgs; stdenv.mkDerivation rec {
      pname = "libedgetpu";
      version = "grouper";


      src = fetchFromGitHub {
        owner = "google-coral";
        repo = pname;
        rev = "release-${version}";
        sha256 = "sha256-73hwItimf88Iqnb40lk4ul/PzmCNIfdt6Afi+xjNiBE=";
      };

      patches = [ ./libedgetpu-stddef.diff ];

      makeFlags = ["-f" "makefile_build/Makefile" "libedgetpu" ];

      buildInputs = [ libusb1 pkgs.abseil-cpp pkgs.flatbuffers ];

      nativeBuildInputs = [ xxd ];

        NIX_CXXSTDLIB_COMPILE = "-std=c++17";

      TFROOT = "${fetchFromGitHub {
        owner = "tensorflow";
        repo = "tensorflow";
        rev = "v2.7.0";  # replace with the version you need
        sha256 = "sha256-n7jRDPeXsyq4pEWSWmOCas4c8VsArIKlCuwvSU/Ro/c=";  # replace with the actual SHA256
      }}";

      enableParallelBuilding = false;

      installPhase = ''
        mkdir -p $out/lib
        cp out/direct/k8/libedgetpu.so.1.0 $out/lib
        ln -s $out/lib/libedgetpu.so.1.0 $out/lib/libedgetpu.so.1
      '';
    };

    defaultPackage.x86_64-linux = self.packages.x86_64-linux.libedgetpu;

    devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs {
            inherit system;
            overlays = [ poetry2nix.overlay ];
          };

          poetryEnv = pkgs.poetry2nix.mkPoetryEnv {
            projectDir = ./.;
            python = pkgs.python310;
          };
        in
        {
          default = pkgs.mkShell {
            buildInputs = with pkgs; [
              poetry
              gcc
             stdenv.cc.cc.lib

            ];
          };
        });

  };
}

```
pyproject.toml
```
[tool.poetry]
name = "coral"
version = "0.1.0"
description = ""
readme = "README.md"

[tool.poetry.dependencies]
python = ">=3.10,<3.12"
ultralytics = "^8.0.147"
numpy = "^1.25.2"
nvidia-cuda-runtime-cu11 = "11.7.99"
nvidia-cuda-cupti-cu11 = "11.7.101"
nvidia-cudnn-cu11 = "8.5.0.96"
nvidia-cublas-cu11 = "11.10.3.66"
nvidia-cufft-cu11 = "10.9.0.58"
nvidia-curand-cu11 = "10.2.10.91"
nvidia-cusolver-cu11 = "11.4.0.1"
nvidia-cusparse-cu11 = "11.7.4.91"
nvidia-nccl-cu11 = "=2.14.3"
nvidia-nvtx-cu11 = "11.7.91"
triton = "2.0.0"
opt-einsum = "3.3"
tensorflow = "v2.8.0"


[build-system]
requires = ["poetry-core"]
build-backend = "poetry.core.masonry.api"
```
For running on the USB device I had to export the nano model from yolo like this
```
yolo export model=yolov8n.pt format=edgetpu optimize int8 imgsz=608,352
````

The 640 models would not load and would crash with something like

Deadline exceeded: USB transfer error 2 [LibUsbDataOutCallback]

For reasons I don't understand I also have to manually set the LD_LIBRARY_PATH for the gcc/glib. I'm sure there's something stupid I'm missing in the flake here
`
LD_LIBRARY_PATH=/nix/store/2w4k8nvdyiggz717ygbbxchpnxrqc6y9-gcc-12.2.0-lib/lib/:/nix/store/n2y7xr21b4vvsap4zyxqvcqid5zr080f-libglvnd-1.5.0/lib/:/nix/store/phl7g6rn4qhl2pkm76167c5k6kp3jyzs-glib-2.74.0/lib/:./result/lib/:/nix/store/6549jyzmdk7mqv3wvrqbqjr02zjp9csw-zlib-1.2.13/lib/:/nix/store/a1kjcwxadb1z0dky08a2brqjh4n49yla-cudatoolkit-11.8.0/lib/ poetry run yolo predict task=detect model=yolov8n_saved_model/yolov8n_full_integer_quant_edgetpu.tflite imgsz=608,352 source=Bullet-Right_2023-08-02T00-05-08.196Z.jpeg`
