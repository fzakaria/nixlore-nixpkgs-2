From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Wed, 22 Nov 2023 17:38:16 +0000
Message-ID: <158079.rc1402464566@nixpkgs.nixlore.dev>
In-Reply-To: <158079.patch.de4a4922bece@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev> <158079.patch.de4a4922bece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079#discussion_r1402464566
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -155,6 +155,9 @@ in
>          "Use services.xserver.fontPath instead of useXFS")
>        (mkRemovedOptionModule [ "services" "xserver" "useGlamor" ]
>          "Option services.xserver.useGlamor was removed because it is unnecessary. Drivers that uses Glamor will use it automatically.")
> +      (mkRemovedOptionModule ["services" "xserver" "videoDriver" ]
> +        "Use hardware.gpu.drivers instead")
> +      (mkRenamedOptionModule [ "services" "xserver" "videoDrivers" ] [ "hardware" "gpu" "drivers" ])

I think this option should either stay under xorg or be removed entirely. What's in this list are the xorg DDX drivers, not OGL/VK/whatever drivers. Deriving the latter from the former has always been a bad pattern IMHO.

Instead, we should have an option where you can enable specific drivers directly and ideally also pass driver packages as overrides.

Something like
```
hardware.drivers.<driver> = {
  enable = true;
  package = ...;
  driverSpecificOption = ...;
};
```
for `mesa`, `amdvlk`, `nvidia`, `amdgpu-pro` and whatever other significant driver packages exist.

I also think we might want to have a per-API interface. APIs would include obvious ones like OGL and VK but also OpenCL, VAAPI, oneAPI, CUDA, rocm and various other acceleration APIs for TPUs and the like; anything that facilitates talking to specialised hardware and requires a central userspace component basically.

Each API would have the option to enable/disable (a headless media server might not need OGL/VK but might want VAAPI for instance), declaring available drivers (many APIs allow multiple drivers to co-exist) and perhaps the option to set a preferred/primary driver where applicable.

Something like:
```Nix
hardware.acceleration.<api> = {
  enable = ...;
  packages = { ... };
  preferredPackage = config.hardware.acceleration.packages.<driver>;
  apiSpecificOption = ...;
};
```
The `<driver>.enable` option would place its package into every API the driver implements, allowing the user to override a certain driver's package "globally".

When the desktop is enabled (that setting should also be moved out of xorg), we would enable the `mesa` driver and the OGL and VAAPI APIs.
If a user requires the nvidia driver, they would set `hardware.drivers.nvidia.enable = true` which would in-turn also enable the kernel module. Should they need an older driver, they'd set `hardware.drivers.nvidia.package = nvidia_xyz;`.
Enabling steam (or some other gaming related thing) would enable the VK driver.

What do you think of this design?
