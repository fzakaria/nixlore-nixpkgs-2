From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Wed, 27 Apr 2022 09:50:54 +0000
Message-ID: <125354.c1110801089@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-1110801089
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that nixos-hardware overlay has adjusted `compatible` https://github.com/NixOS/nixos-hardware/blob/master/raspberry-pi/4/poe-hat.nix#L29

You can consult logs to see if the overlay is applied to the right DTB. The mechanism compares `comatible` of the DTB https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/device-tree/default.nix#L16 vs `compatible` of the overlay https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/device-tree/default.nix#L19 and only applies overlay if they match (in which case you get `Applying overlay` log message https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/device-tree/default.nix#L22).

For further debugging you can build just a `config.hardware.deviceTree.package` 
* query compatible  `fdtget -t s ./result/bcm2711-rpi-4-b.dtb / compatible`
* decompile using `dtc -I dtb -O dts ./result/bcm2711-rpi-4-b.dtb | less`

That said, your compatible won't match pi4 - you either need to set it to `raspberrypi` (in which case it applies to *all* rpi device trees) or `brcm,bcm2711` for just pi4.
