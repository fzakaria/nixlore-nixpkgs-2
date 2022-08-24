From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: #188084 breaks nixos profiles using NVIDIA video driver
Date: Wed, 24 Aug 2022 19:17:32 +0000
Message-ID: <188206.c1226139169@nixpkgs.nixlore.dev>
In-Reply-To: <188206@nixpkgs.nixlore.dev>
References: <188206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188206#issuecomment-1226139169
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess removing [this line](https://github.com/NixOS/nixpkgs/blob/0b4b412714e798056424b5e01e04a8bf462a9859/nixos/modules/hardware/video/nvidia.nix#L263) would solve the problem. Currently testing this hotfix, but as I am no export on the matter, this is probably not the solution.

It probably is the solution. Setting `glamor` only ever made sense for when `intel` was in `services.xserver.videoDrivers`. [NVIDIA PRIME render offload requires `modesetting`](https://download.nvidia.com/XFree86/Linux-x86_64/515.65.01/README/primerenderoffload.html) and that should automatically enable glamor. From what I can tell the mechanism that specifies the driver for the device still specifies modesetting.
