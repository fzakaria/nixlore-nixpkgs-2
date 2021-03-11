From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kodi: plugins cleanup
Date: Thu, 11 Mar 2021 01:40:08 +0000
Message-ID: <115871.rc592004717@nixpkgs.nixlore.dev>
In-Reply-To: <115871.patch.901b43d439db@nixpkgs.nixlore.dev>
References: <115871@nixpkgs.nixlore.dev> <115871.patch.901b43d439db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115871#discussion_r592004717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
> @@ -0,0 +1,251 @@
> [...]
> +assert pulseSupport -> libpulseaudio != null;
> +assert rtmpSupport  -> rtmpdump != null;
> +assert sambaSupport -> samba != null;
> +assert udevSupport  -> udev != null;
> +assert usbSupport   -> libusb-compat-0_1 != null && ! udevSupport; # libusb-compat-0_1 won't be used if udev is avaliable
> +assert vdpauSupport -> libvdpau != null;
> +assert waylandSupport -> wayland != null && wayland-protocols != null && waylandpp != null && libxkbcommon != null;
> +assert gbmSupport || waylandSupport || x11Support;

```suggestion
assert usbSupport -> !udevSupport; # libusb-compat-0_1 won't be used if udev is avaliable
assert gbmSupport || waylandSupport || x11Support;
```
