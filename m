From: "sash-a" <sash-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: Using the GPU inside the container with `--nvidia` does not work
Date: Fri, 20 Jun 2025 15:36:44 +0000
Message-ID: <241316.c2992086156@nixpkgs.nixlore.dev>
In-Reply-To: <241316@nixpkgs.nixlore.dev>
References: <241316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241316#issuecomment-2992086156
X-GitHub-Login: sash-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on NixOS 25.05, here's the relevant config:

```
  services.xserver.videoDrivers = ["nvidia"];

  hardware = {
    graphics.enable = true;
    nvidia-container-toolkit.enable = true;
    nvidia = {
      modesetting.enable = true;
      powerManagement.enable = true;
      powerManagement.finegrained = false;
      open = true;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
    };
  };

  virtualisation = {
    containers.enable = true;
    oci-containers.backend = "podman";
    podman = {
      enable = true;
      defaultNetwork.settings.dns_enabled = true;
    };
    docker = {
      enable = true;
      # Use the rootless mode - run Docker daemon as non-root user
      rootless = {
        enable = true;
        setSocketVariable = false;
      };
    };
  };

  environment.systemPackages = with pkgs; [
    cudaPackages.cudatoolkit
    nvidia-container-toolkit
    distrobox
  ];
```

I have podman and docker because I initially tried docker as the distrobox backend and then tried podman.

This podman command works and prints my GPU:
```
$ podman run --rm --device nvidia.com/gpu=all --security-opt=label=disable ubuntu nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 5070 Ti (UUID: GPU-977b89f6-d5f3-4f20-7efe-dafa7bf48299)
```

Similarly this docker command works:
```
$ docker run --rm --device=nvidia.com/gpu=all ubuntu nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 5070 Ti (UUID: GPU-977b89f6-d5f3-4f20-7efe-dafa7bf48299)
```

> What's the podman invocation

Sorry not sure what you mean by invocation?

I did also find [this issue](https://github.com/NixOS/nixpkgs/issues/412324) which seems related

Appreciate any help, this is my third day of NixOS so I'm still learning the ropes 😅
