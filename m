From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Sun, 18 Oct 2020 21:25:29 +0000
Message-ID: <90152.c711425977@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-711425977
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually the error is slightly different:
> 
> ```diff
>  % __GLX_VENDOR_LIBRARY_NAME=nvidia glxinfo
>  name of display: :0
>  X Error of failed request:  BadValue (integer parameter out of range for operation)
>    Major opcode of failed request:  150 (GLX)
> -  Minor opcode of failed request:  3 (X_GLXCreateContext)
> +  Minor opcode of failed request:  24 (X_GLXCreateNewContext)
>    Value in failed request:  0x0
>    Serial number of failed request:  {varies}
>    Current serial number in output stream:  {varies}
> ```

At the moment I'm away from my laptop so I can't give you the exact configuration, but I know I'm using the master and everything is functional, make these checks:
- Use lightdm or sddm as display manager
`services.xserver.displayManager.lightdm.enable = true;`
- Enable OpenGL (+ Steam for me)
```nix
hardware.opengl.enable = true;
hardware.opengl.driSupport32Bit = true;
hardware.opengl.extraPackages32 = with pkgs.pkgsi686Linux; [ libva ];
```
- GPU config
```nix
services.xserver.videoDrivers = [ "nvidia" ];
  services.xserver.dpi = 96;
  hardware.nvidia.prime = {
    offload.enable = true;
    # Bus ID of the Intel GPU. You can find it using lspci, either under 3D or VGA
    intelBusId = "PCI:0:2:0";
    # Bus ID of the NVIDIA GPU. You can find it using lspci, either under 3D or VGA
    nvidiaBusId = "PCI:1:0:0";
  };
```
- Make sure your user is in the video group
```nix
# User
  users.users.bryan = {
    isNormalUser = true;
    extraGroups = [
      "adbusers"
      "docker"
      "video"
      "networkmanager"
      "wheel"
      "vboxusers"
      "libvirtd"
    ];
  };
```
I also use two alias for this:
```nix
environment.shellAliases = {
whichgpu = "glxinfo | grep vendor";
nvidiaon =
      "export __NV_PRIME_RENDER_OFFLOAD=1; export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0; export __GLX_VENDOR_LIBRARY_NAME=nvidia; export __VK_LAYER_NV_optimus=NVIDIA_only; glxinfo | grep vendor; echo OK!";
};
```
