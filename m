From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Sat, 13 Feb 2021 23:50:12 +0000
Message-ID: <90152.c778694992@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-778694992
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bryanasdev000 I tested sway without gdm in a tty but it fails for me
> ![WhatsApp Image 2021-02-12 at 8 29 01 PM](https://user-images.githubusercontent.com/47824004/107784620-add3c100-6d71-11eb-9305-4723ad33799c.jpg)

Well, I thinks that closes this issue, Wayland in general does not seem to support NVIDIA proprietary drivers much less PRIME.

> @bryanasdev000 also maybe have a look at this #108672. Since the issues are related to startup?

Thanks, I will check.

> @bryanasdev000 also maybe have a look at this #108672. Since the issues are related to startup?



> So I installed GNOME with GDM and on the first boot it worked, this is the output of journalctl:
> 
> ```
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) Module fb: vendor="X.Org Foundation"
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]:         compiled for 1.20.10, module version = 1.0.0
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]:         ABI class: X.Org ANSI C Emulation, version 0.4
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (==) NVIDIA(G0): Depth 24, (==) framebuffer bpp 32
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (==) NVIDIA(G0): RGB weight 888
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (==) NVIDIA(G0): Default visual is TrueColor
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (==) NVIDIA(G0): Using gamma correction (1.0, 1.0, 1.0)
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (**) Option "AllowNVIDIAGpuScreens"
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (**) NVIDIA(G0): Enabling 2D acceleration
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) Loading sub module "glxserver_nvidia"
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) LoadModule: "glxserver_nvidia"
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) Loading /nix/store/9gb06h33jyh95kslx8raggsmamklgixs-nvidia-x11-460.39-5.10.13-bin/lib/xorg/modules/extensions/libglx>
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) Module glxserver_nvidia: vendor="NVIDIA Corporation"
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]:         compiled for 1.6.99.901, module version = 1.0.0
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]:         Module class: X.Org Server Extension
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) NVIDIA GLX Module  460.39  Thu Jan 21 21:51:40 UTC 2021
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) NVIDIA: The X server supports PRIME Render Offload.
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) NVIDIA(G0): NVIDIA GPU GeForce GTX 1050 (GP107-A) at PCI:1:0:0 (GPU-0)
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (--) NVIDIA(G0): Memory: 4194304 kBytes
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (--) NVIDIA(G0): VideoBIOS: 86.07.50.00.74
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) NVIDIA(G0): Detected PCI Express Link width: 16X
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) NVIDIA(G0): Validated MetaModes:
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) NVIDIA(G0):     "NULL"
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) NVIDIA(G0): Virtual screen size determined to be 640 x 480
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (WW) NVIDIA(G0): Unable to get display device for DPI computation.
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (==) NVIDIA(G0): DPI set to (75, 75); computed from built-in default
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: WARNING: Kernel has no file descriptor comparison support: Function not implemented
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (==) modeset(0): Backing store enabled
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (==) modeset(0): Silken mouse enabled
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) modeset(0): Initializing kms color map for depth 24, 8 bpc.
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (==) modeset(0): DPMS enabled
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) modeset(0): [DRI2] Setup complete
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) modeset(0): [DRI2]   DRI driver: iris
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) modeset(0): [DRI2]   VDPAU driver: va_gl
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (WW) NVIDIA: Failed to bind sideband socket to
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (WW) NVIDIA:     '/var/run/nvidia-xdriver-75bdc776' Permission denied
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) NVIDIA: Using 24576.00 MB of virtual memory for indirect memory
> feb 13 12:05:41 link-gl63-8rc /nix/store/aj577n6nkv20fbynciyd69c2hm72nqj6-gdm-3.38.2.1/libexec/gdm-x-session[1884]: (II) NVIDIA:     access.
> ```
> 
> Then I've rebooted and it didn't work again, here I will share the journalcttl and dmesg if they help:
> https://gist.github.com/Alderaeney/e7dc94ba88e70815c7889e469aa59cb7
> https://gist.github.com/Alderaeney/99fcf4eee63a78a8223a371f6f4ad5d3
> 
> The only changes I've made were removing the hidepid setting from the configuration.nix.

The output of journalctl is very similar to mine.

Thanks for the logs, it will help in the comparison.

Another interesting point, I use physlock and I have the habit of turning on the laptop with the lid closed, in GDM this is causing the physlock to lock up right after startup, after entering the password it takes me to the GDM, the curious thing is that all times this happened I also managed to use PRIME normally.

I don't remember the same phenomenon happening with LightDM or SDDM.
