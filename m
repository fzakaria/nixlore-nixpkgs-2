From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09][21.03] PRIME render offload doesn't work on latest builds
Date: Fri, 03 Dec 2021 18:10:13 +0000
Message-ID: <98942.c985725899@nixpkgs.nixlore.dev>
In-Reply-To: <98942@nixpkgs.nixlore.dev>
References: <98942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98942#issuecomment-985725899
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get back to the first issue, here's my method to get nvidia offloading:

Start a session with a conf without nvidia, like:
```
services.xserver.enable = true;
services.xserver.displayManager = {
    gdm = {
      enable = true;
      wayland = true;
   };
  defaultSession = "gnome"; # means gnome-wayland
};
services.xserver.desktopManager.gnome.enable = true;
```

when logged in, change the conf to add the nvidia drivers, like so:
```
services.xserver.enable = true;
services.xserver.displayManager = {
    gdm = {
      enable = true;
      wayland = true;
   };
  defaultSession = "gnome"; # means gnome-wayland
};
services.xserver.desktopManager.gnome.enable = true;
services.xserver.videoDrivers = [ "nvidia" ];
hardware.nvidia = {
    prime = {
      offload.enable = true;
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };

```

then run:
```sh
sudo nixos-rebuild test
sudo modprobe -r nouveau
sudo nvidia-smi
nvidia-offload glxgears -info
```
