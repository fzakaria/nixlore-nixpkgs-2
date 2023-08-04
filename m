From: "skyrgobbler" <skyrgobbler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: add Olimex A64 OLinuXino
Date: Fri, 04 Aug 2023 13:39:31 +0000
Message-ID: <156034.c1665623718@nixpkgs.nixlore.dev>
In-Reply-To: <156034@nixpkgs.nixlore.dev>
References: <156034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156034#issuecomment-1665623718
X-GitHub-Login: skyrgobbler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build uboot I get a failure due to `scp.bin` not existing...
```
error: builder for '/nix/store/fv5n8y277mxgh7sn895njvxs3hwyz49n-uboot-a64-olinuxino-emmc_defconfig-aarch64-unknown-linux-gnu-2023.01.drv' failed with exit code 2;
       last 10 log lines:
       >   DTC     arch/arm/dts/sun50i-a64-teres-i.dtb
       >   SHIPPED dts/dt.dtb
       >   CAT     u-boot-dtb.bin
       >   MKIMAGE u-boot.img
       >   COPY    u-boot.dtb
       >   MKIMAGE u-boot-dtb.img
       >   COPY    u-boot.bin
       >   BINMAN  .binman_stamp
       > binman: Filename 'scp.bin' not found in input path (.,.,./board/sunxi,arch/arm/dts) (cwd='/build/u-boot-2023.01')
       > make: *** [Makefile:1114: .binman_stamp] Error 1
       For full logs, run 'nix log /nix/store/fv5n8y277mxgh7sn895njvxs3hwyz49n-uboot-a64-olinuxino-emmc_defconfig-aarch64-unknown-linux-gnu-2023.01.drv'.
```
(full log at [log.log](https://github.com/NixOS/nixpkgs/files/12259882/log.log)

This happens for emulated compilation or cross compilation. Any ideas?
