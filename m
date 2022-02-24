From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k40-whisperer: init at 0.59
Date: Thu, 24 Feb 2022 14:18:12 +0000
Message-ID: <152471.rc813922898@nixpkgs.nixlore.dev>
In-Reply-To: <152471.rc776049051@nixpkgs.nixlore.dev>
References: <152471@nixpkgs.nixlore.dev> <152471.rc776049051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152471#discussion_r813922898
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k40-whisperer/default.nix b/pkgs/applications/misc/k40-whisperer/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    pyusb
> +    pillow
> +    pyclipper
> +    tkinter
> +  ]);
> +
> +  udevRule = writeText "k40-whisperer.rules" ''
> +    SUBSYSTEM=="usb", ATTRS{idVendor}=="1a86", ATTRS{idProduct}=="5512", ENV{DEVTYPE}=="usb_device", MODE="0664", GROUP="users"

Configurable via argument, defaulting to `k40`.
