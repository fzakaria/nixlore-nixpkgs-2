From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-docker fails when intel-driver is used for xserver because libnvidia-ml.so.1 is not found
Date: Tue, 27 Jul 2021 04:45:17 +0000
Message-ID: <131608.c887204732@nixpkgs.nixlore.dev>
In-Reply-To: <131608@nixpkgs.nixlore.dev>
References: <131608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131608#issuecomment-887204732
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the host it seems that the nvidia driver somehow exposes these nvidia tools on the folder /run/nvidia-docker/bin/. They are only found there if the xserver is run by nvidia.
They are also accessible from within /run/current-system/sw/bin and link to the nvidia-x11 package:

```
[I] moritz@moxps ~> ls -lh (which nvidia-smi)
lrwxrwxrwx 1 root root 91 Jan  1  1970 /run/current-system/sw/bin/nvidia-smi -> /nix/store/4c30y48knq77ns72312p8vvp59nvn0m0-nvidia-x11-460.73.01-5.10.50-bin/bin/nvidia-smi
```

The mechanism by which libnvidia-container loads these binaries (i.e. nvidia-smi and 4 others) into the running container, can be inferred from here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/libnvidia-container/libnvc-ldconfig-and-path-fixes.patch (note the use of the path /run/nvidia-docker/bin/)

That's all I understood as of now.
