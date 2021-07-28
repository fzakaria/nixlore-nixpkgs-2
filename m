From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-docker fails when intel-driver is used for xserver because libnvidia-ml.so.1 is not found
Date: Wed, 28 Jul 2021 22:32:42 +0000
Message-ID: <131608.c888663749@nixpkgs.nixlore.dev>
In-Reply-To: <131608@nixpkgs.nixlore.dev>
References: <131608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131608#issuecomment-888663749
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE: Got it working by post-patching libnvidia-container (https://github.com/NixOS/nixpkgs/pull/132655)

While this is not merged, the following overlay can pull the modified libnvidia-container code into your configuration:

```
    mkNvidiaContainerPkg = { name, containerRuntimePath, configTemplate, additionalPaths ? [] }:
      let
        nvidia-container-runtime = pkgs.callPackage "${inputs.nixpkgs}/pkgs/applications/virtualization/nvidia-container-runtime" {
          inherit containerRuntimePath configTemplate;
        };
      in pkgs.symlinkJoin {
        inherit name;
        paths = [
          # (callPackage ../applications/virtualization/libnvidia-container { })
          (pkgs.callPackage "${inputs.nixpkgs-local}/pkgs/applications/virtualization/libnvidia-container" { })  # this is the patched version
          nvidia-container-runtime
          (pkgs.callPackage "${inputs.nixpkgs}/pkgs/applications/virtualization/nvidia-container-toolkit" {
            inherit nvidia-container-runtime;
          })
        ] ++ additionalPaths;
      };
```

I compiled all the required steps for getting nvidia-docker to run on an eGPU on NixOS, while running X-server on Intel: https://www.moritzs.de/biology/deeplearning/nixos-egpu-nvidia-docker/
