From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 8.9.1 -> 9.0.0
Date: Mon, 20 Feb 2023 20:18:47 +0000
Message-ID: <206240.c1437509069@nixpkgs.nixlore.dev>
In-Reply-To: <206240@nixpkgs.nixlore.dev>
References: <206240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206240#issuecomment-1437509069
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > With the interpreter fixes, I still cannot start GitKraken on Wayland (it worked before the update):
> > > ```
> > > $ gitkraken
> > > [96242:0121/164716.352396:ERROR:sandbox_linux.cc(377)] InitializeSandbox() called with multiple threads in process gpu-process.
> > > ```
> >
> >
> > DId you find a fix?
>
> By the time this made it into`nixos-unstable`, this issue disappeared. I don't know why.

Wait you're actually able to run GitKraken on Wayland (without XWayland)? Mine fails on Hyprland with:
```
# gitkraken --enable-features=UseOzonePlatform --ozone-platform=wayland
[1455001:0220/201342.280249:ERROR:egl_util.cc(74)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[1455001:0220/201342.280862:ERROR:viz_main_impl.cc(188)] Exiting GPU process due to errors during initialization
LaunchProcess: failed to execvp:
xdg-settings
[1454964:0220/201342.355628:ERROR:cursor_loader.cc(116)] Failed to load a platform cursor of type kNull
```
(My NixOS config):

Code
```
services.xserver.videoDrivers = [ "nvidia" ]; # Wayland
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;

hardware.opengl = {
  enable = true;
  driSupport = true; # Vulkan
  
  extraPackages = with pkgs; [
    vaapiVdpau
    libvdpau-va-gl
  ];
};
```
