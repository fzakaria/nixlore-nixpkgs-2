From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix libnvidia-container when running x-server on intel
Date: Fri, 28 Jan 2022 18:21:16 +0000
Message-ID: <132655.c1024491352@nixpkgs.nixlore.dev>
In-Reply-To: <132655@nixpkgs.nixlore.dev>
References: <132655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132655#issuecomment-1024491352
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the underlying issue (which might allow less hacky workarounds or even a proper fix):

In the [beginning of nvidia.nix](https://github.com/NixOS/nixpkgs/blob/ed4771d6e23001d55bf6b422699ad798dcd61d77/nixos/modules/hardware/video/nvidia.nix#L18) the variable `enabled` is defined to be `null` if the value `"nvidia"` is NOT in `config.services.xserver.videoDrivers`. 

This is in fact the case in my setup (I use  intel as video driver and only rely on nvidia for GPGPU/nvidia-docker).  In [line 179](https://github.com/NixOS/nixpkgs/blob/ed4771d6e23001d55bf6b422699ad798dcd61d77/nixos/modules/hardware/video/nvidia.nix#L179), code is only evaluated if enabled evaluates to `true`.

Therefore, the relevant [code](https://github.com/NixOS/nixpkgs/blob/ed4771d6e23001d55bf6b422699ad798dcd61d77/nixos/modules/hardware/video/nvidia.nix#L336) to propagate the docker binaries is ignored.

`    systemd.tmpfiles.rules = optional config.virtualisation.docker.enableNvidia
        "L+ /run/nvidia-docker/bin - - - - ${nvidia_x11.bin}/origBin"
      ++ optional (nvidia_x11.persistenced != null && config.virtualisation.docker.enableNvidia)
        "L+ /run/nvidia-docker/extras/bin/nvidia-persistenced - - - - ${nvidia_x11.persistenced}/origBin/nvidia-persistenced";
`

@knedlsepp based on this, can you think of a simple solution? We could add an else-statement to the mkIf and only call this relevant code snippet in case enabled is false? 
PS: I moved to Vienna 3 weeks ago. Awesome city you got here! :)
