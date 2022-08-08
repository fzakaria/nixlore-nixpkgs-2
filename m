From: "karthanistyr" <karthanistyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberrypi 400: eth0: failed to connect to PHY
Date: Mon, 08 Aug 2022 19:49:10 +0000
Message-ID: <183019.c1208541189@nixpkgs.nixlore.dev>
In-Reply-To: <183019@nixpkgs.nixlore.dev>
References: <183019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183019#issuecomment-1208541189
X-GitHub-Login: karthanistyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

more context: diff between a working rpi OS live device tree and a non-working nixos live device tree
https://gist.github.com/karthanistyr/c6ccfb85f1faea4aa012a442ec0b0040

with the kind help of @K900 and @samueldr

relevant line: https://gist.github.com/karthanistyr/c6ccfb85f1faea4aa012a442ec0b0040#file-live_device_trees-diff-L162
```diff
@@ -626,7 +662,7 @@
 				ethernet-phy@1 {
 					led-modes = <0x00 0x08>;
 					phandle = <0x2e>;
-					reg = <0x01>;
+					reg = <0x00>;
 				};
 			};
 		};
```
I quickly hacked together the firmware-provided `bcm2711-rpi-400.dtb` and changed the reg value for `ethernet-phy@1` from `0x01` to `0x00`, recompiled and overwrote both dtbs on the sd card in `FIRMWARE` and `NIXOS_SD/boot/nixos/<whatever>-dtbs/broadcom`.

ethernet comes up and works
