From: "khunt-tiltfive" <khunt-tiltfive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Thu, 08 Jun 2023 16:45:46 +0000
Message-ID: <236695.rc1223310098@nixpkgs.nixlore.dev>
In-Reply-To: <236695.patch.af9c4bb62b94@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.patch.af9c4bb62b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1223310098
X-GitHub-Login: khunt-tiltfive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tiltfive.nix b/nixos/modules/hardware/tiltfive.nix
> @@ -0,0 +1,93 @@
> [...]
> +    # customize the group which has access to the tiltfive devices (ie. the
> +    # group under which the driver service runs).
> +    services.udev.extraRules = ''
> +      # Tilt Five glasses
> +      SUBSYSTEMS=="usb", ATTRS{idVendor}=="32f8", ATTRS{idProduct}=="9200", GROUP="${cfg.group}"
> +
> +      # Tilt Five glasses (wrong speed)
> +      SUBSYSTEMS=="usb", ATTRS{idVendor}=="32f8", ATTRS{idProduct}=="2150", GROUP="${cfg.group}"

There's an upstream bug that means this is incorrect. PID for wrong speed should be `2510`.
Upstream fix for this should be present in upstream driver release 1.4.0
