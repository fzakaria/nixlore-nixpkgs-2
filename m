From: "pongo1231" <pongo1231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop muxless nvidia card don't work with 2 displays on PRIME Offload
Date: Fri, 21 Oct 2022 21:53:34 +0000
Message-ID: <189378.c1287472174@nixpkgs.nixlore.dev>
In-Reply-To: <189378@nixpkgs.nixlore.dev>
References: <189378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189378#issuecomment-1287472174
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hitting the issue here too on my laptop with an Intel + NVIDIA setup. In addition I seem to be unable to pass any arguments through the X config to the driver which prevents me from enabling coolbits to enable overclocking. I'm trying to enable coolbits by using this config:

```
Section "Device"
        Identifier      "iGPU"
        Driver          "intel"
        BusID          "PCI:0:2:0"
EndSection

Section "Screen"
        Identifier      "iGPU"
        Device         "iGPU"
EndSection

Section "Device"
        Identifier      "dGPU"
        Driver          "nvidia"
        BusID          "PCI:1:0:0"
        Option         "Coolbits" "24"
EndSection

Section "Screen"
        Identifier      "dGPU"
        Device         "dGPU"
        Option         "AllowEmptyInitialConfiguration"
EndSection

```

This works fine on Arch if I put it in `/etc/X11/xorg.conf.d` but doesn't seem to have any effect in NixOS even if I attempt to override xorg.conf by using `services.xserver.config = lib.mkForce ...`.

Also it seems like `nvidia-settings` is missing some options on this setup too. This is what it looks like under NixOS:

![image](https://user-images.githubusercontent.com/4201956/197294173-b9e73c0e-307d-4d63-9012-31cdeb92ead9.png)

And what it's supposed to look like:

![image](https://user-images.githubusercontent.com/4201956/197294208-59db0b30-cf6f-45fa-a93e-a1c346331623.png)
