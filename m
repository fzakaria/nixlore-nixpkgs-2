From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/device-tree: fix application of overlays
Date: Wed, 28 Dec 2022 23:26:01 +0000
Message-ID: <205595.c1366979272@nixpkgs.nixlore.dev>
In-Reply-To: <205595@nixpkgs.nixlore.dev>
References: <205595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205595#issuecomment-1366979272
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on a Raspberry Pi CM4 running NixOS 22.11, and this works great.

Without this patch:

```console
$ nix log /nix/store/smj5hg1xl370z4m9mz59wgjn9plg3yjx-device-tree-overlays
./broadcom -> /nix/store/smj5hg1xl370z4m9mz59wgjn9plg3yjx-device-tree-overlays/./broadcom
'./broadcom/bcm2711-rpi-cm4.dtb' -> '/nix/store/smj5hg1xl370z4m9mz59wgjn9plg3yjx-device-tree-overlays/./broadcom/bcm2711-rpi-cm4.dtb'
Applying overlay i2c1-okay-overlay to bcm2711-rpi-cm4.dtb... ok
Applying overlay dwc2-overlay to bcm2711-rpi-cm4.dtb... ok
Skipping overlay rpi4-cpu-revision: incompatible with bcm2711-rpi-cm4.dtb
```

With this patch:

```console
$ nix log /nix/store/gkn9rn1mk7q3f6cd6xj0irhssxg6k0wl-device-tree-overlays
./broadcom -> /nix/store/gkn9rn1mk7q3f6cd6xj0irhssxg6k0wl-device-tree-overlays/./broadcom
'./broadcom/bcm2711-rpi-cm4.dtb' -> '/nix/store/gkn9rn1mk7q3f6cd6xj0irhssxg6k0wl-device-tree-overlays/./broadcom/bcm2711-rpi-cm4.dtb'
Applying overlay i2c1-okay-overlay to bcm2711-rpi-cm4.dtb... ok
Applying overlay dwc2-overlay to bcm2711-rpi-cm4.dtb... ok
Skipping overlay rpi4-cpu-revision: incompatible with bcm2711-rpi-cm4.dtb
Applying overlay rpi4-pcf8523-overlay to bcm2711-rpi-cm4.dtb... ok
```

Note the last overlay `rpi4-pcf8523-overlay` which was silently skipped without the patch.
