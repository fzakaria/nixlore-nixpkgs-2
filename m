From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Thu, 18 Mar 2021 17:06:15 +0000
Message-ID: <111551.c802122577@nixpkgs.nixlore.dev>
In-Reply-To: <111551@nixpkgs.nixlore.dev>
References: <111551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111551#issuecomment-802122577
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The addition of "amdgpu" before "radeon" broke the xserver startup on my setup with a Radeon HD 7870:
> 
> ```
> xserver-wrapper[928]: (II) Module glx: vendor="X.Org Foundation"
> xserver-wrapper[928]:         compiled for 1.20.10, module version = 1.0.0
> xserver-wrapper[928]:         ABI class: X.Org Server Extension, version 10.0
> xserver-wrapper[928]: (II) LoadModule: "amdgpu"
> xserver-wrapper[928]: (II) Loading /nix/store/wskn8nd4310xyx2rs6lay19hr93iqcn5-xf86-video-amdgpu-19.1.0/lib/xorg/modules/drivers/amdgpu_drv.so
> xserver-wrapper[928]: (II) Module amdgpu: vendor="X.Org Foundation"
> xserver-wrapper[928]:         compiled for 1.20.10, module version = 19.1.0
> xserver-wrapper[928]:         Module class: X.Org Video Driver
> xserver-wrapper[928]:         ABI class: X.Org Video Driver, version 24.1
> xserver-wrapper[928]: (II) AMDGPU: Driver for AMD Radeon:
> xserver-wrapper[928]:         All GPUs supported by the amdgpu kernel driver
> xserver-wrapper[928]: (II) AMDGPU(0): [KMS] drm report modesetting isn't supported.
> xserver-wrapper[928]: (EE) Screen 0 deleted because of no matching config section.
> xserver-wrapper[928]: (II) UnloadModule: "amdgpu"
> xserver-wrapper[928]: (EE) Device(s) detected, but none match those in the config file.
> xserver-wrapper[928]: (EE)
> xserver-wrapper[928]: Fatal server error:
> xserver-wrapper[928]: (EE) no screens found(EE)
> xserver-wrapper[928]: (EE)
> xserver-wrapper[928]: Please consult the The X.Org Foundation support
> xserver-wrapper[928]:          at http://wiki.x.org
> xserver-wrapper[928]:  for help.
> xserver-wrapper[928]: (EE) Please also check the log file at "/dev/null" for additional information.
> xserver-wrapper[928]: (EE)
> xserver-wrapper[928]: (EE) Server terminated with error (1). Closing log file.
> ```
> 
> Every change of defaults will probably beak somebody's setup. I'm not sure if there is something we can/should do about this. I can work around it by forcing the radeon driver. It would be nice if it worked out of the box though.

Maybe copying the order from one of the most popular Distros like Fedora or Debian would be a good idea. I am sure that all those cards (old and new AMD cards for example) works in Fedora/Debian correctly.
