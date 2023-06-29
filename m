From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: introduce hasSharedLibraries
Date: Thu, 29 Jun 2023 22:07:14 +0000
Message-ID: <240575.c1613864293@nixpkgs.nixlore.dev>
In-Reply-To: <240575@nixpkgs.nixlore.dev>
References: <240575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240575#issuecomment-1613864293
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR causes a rebuild of `arm-none-eabi` because it adds an explicit `--disable-shared` flag to the `./configure` invocation for that platform instead of letting `gcc` figure that out on its own.

These 48 packages are rebuilt:
<pre>
aarch64-linux	ubootPine64LTS
aarch64-linux	spike
x86_64-linux	nixos-install-tools
aarch64-linux	qmk
x86_64-linux	simavr
aarch64-linux	armTrustedFirmwareRK3328
aarch64-linux	ubootOrangePiZeroPlus2H5
aarch64-linux	ubootOdroidC2
aarch64-linux	ubootOlimexA64Olinuxino
aarch64-darwin	qmk
aarch64-linux	gnuk
aarch64-linux	ubootNanoPCT4
aarch64-linux	armTrustedFirmwareAllwinner
x86_64-linux	klipper-firmware
x86_64-linux	armTrustedFirmwareTools
aarch64-darwin	simavr
aarch64-linux	ubootRockPro64
x86_64-linux	tinygo
aarch64-linux	ubootROCPCRK3399
aarch64-linux	klipper-firmware
aarch64-linux	armTrustedFirmwareAllwinnerH616
aarch64-linux	ubootPinebook
x86_64-darwin	tinygo
x86_64-linux	tests.nixos-functions.nixos-test
aarch64-linux	ubootSopine
aarch64-linux	ubootOrangePiZero2
aarch64-linux	ubootPine64
aarch64-linux	armTrustedFirmwareS905
x86_64-linux	gnuk
x86_64-darwin	qmk
aarch64-linux	ubootOrangePi3
x86_64-linux	klipper-genconf
aarch64-linux	ubootPinebookPro
aarch64-linux	nixos-install-tools
aarch64-linux	tinygo
aarch64-linux	ubootBananaPim64
aarch64-linux	armTrustedFirmwareAllwinnerH6
aarch64-linux	ubootRock64
x86_64-linux	spike
aarch64-linux	armTrustedFirmwareRK3399
x86_64-darwin	simavr
aarch64-linux	armTrustedFirmwareQemu
x86_64-linux	fusee-launcher
aarch64-linux	ubootRockPi4
aarch64-linux	simavr
x86_64-linux	qmk
x86_64-linux	klipper-flash
aarch64-darwin	tinygo
</pre>
