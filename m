From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OrangePi r1 plus lts
Date: Mon, 31 Jul 2023 14:01:29 +0000
Message-ID: <230452.c1658434123@nixpkgs.nixlore.dev>
In-Reply-To: <230452@nixpkgs.nixlore.dev>
References: <230452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230452#issuecomment-1658434123
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

U-Boot upstream have just added support for the R1 Plus LTS via https://github.com/u-boot/u-boot/commit/012174e8c1a4cbc2162c2dafe26ef791356b6944 which likely means you can just do a normal U-Boot build with armTrustedFirmwareRK3399 and binman will assemble everything without all the vendor processes required, flashing the resulting `u-boot-rockchip.bin` with `dd ... seek=64`. Though as I've found with my testing on the Rock 4C+, an external TPL (DDR Blob) may still be required to be set via `ROCKCHIP_TPL` and `CONFIG_ROCKCHIP_EXTERNAL_TPL=y`
