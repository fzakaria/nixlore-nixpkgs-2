From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Wed, 27 Apr 2022 11:07:04 +0000
Message-ID: <125354.c1110870475@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-1110870475
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IDK, I just care about rpi-4-b I think, I guess I can change the filter to `hardware.deviceTree.filter = "bcm2711-rpi-4-b.dtb";`?
I'm not seeing a way to set an individual overlay to have a different filter

---

Edit: even just applying it to 4-b it's getting upset:

```
tbs-filtered> ./broadcom -> /nix/store/m70x6ncf157p0hp5viwz9z8z36r8gdx9-dtbs-filtered/./broadcom
dtbs-filtered> './broadcom/bcm2711-rpi-4-b.dtb' -> '/nix/store/m70x6ncf157p0hp5viwz9z8z36r8gdx9-dtbs-filtered/./broadcom/bcm2711-rpi-4-b.dtb'
device-tree-overlays> ./broadcom -> /nix/store/qvjw2lr8wyg9jkymm2bgv1g825zf60jc-device-tree-overlays/./broadcom
device-tree-overlays> './broadcom/bcm2711-rpi-4-b.dtb' -> '/nix/store/qvjw2lr8wyg9jkymm2bgv1g825zf60jc-device-tree-overlays/./broadcom/bcm2711-rpi-4-b.dtb'
device-tree-overlays> Applying overlay rpi-poe-overlay to bcm2711-rpi-4-b.dtb
device-tree-overlays> Failed to apply '/nix/store/r28rra8q081qirjx227m3rjgqp42cv2y-rpi-poe-overlay-dtbo': FDT_ERR_NOTFOUND
```
