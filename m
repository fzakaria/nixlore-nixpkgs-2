From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime: usb blaster support
Date: Sat, 05 Feb 2022 09:10:52 +0000
Message-ID: <156843.rc800037793@nixpkgs.nixlore.dev>
In-Reply-To: <156843.rc800037737@nixpkgs.nixlore.dev>
References: <156843@nixpkgs.nixlore.dev> <156843.rc800037737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156843#discussion_r800037793
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usb-blaster-udev-rules/usb-blaster.rules b/pkgs/os-specific/linux/usb-blaster-udev-rules/usb-blaster.rules
> @@ -0,0 +1,8 @@
> +# USB-Blaster
> +ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6001", MODE="666", TAG+="uaccess"
> +ATTRS{idVendor}=="09fb", ATTRS{idProduct}=="6002", MODE="666", TAG+="uaccess"

FWIW, this is the rule I use:

```
    SUBSYSTEM=="usb", ATTR{manufacturer}=="Altera", ATTR{product}=="USB-Blaster", \
      GROUP="users"
```
