From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-firmware is really big
Date: Wed, 01 Dec 2021 21:05:58 +0000
Message-ID: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

firmwareLinuxNonfree, aka firmware-linux-nonfree, aka https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git is giant. A look today revealed it to be over 700M. This is getting to a size that some machine's firmware can't fit it in to the limited available memory when netbooting.

For reference, Alpine splits the firmware in to several packages: https://pkgs.alpinelinux.org/packages?name=linux-firmware-*&branch=edge&arch=aarch64

```
# Put /lib/firmware/* folders in subpackages
_folders="3com acenic adaptec advansys amd amd-ucode amdgpu ar3k ath10k ath11k
	ath6k ath9k_htc atmel atusb av7110 bnx2 bnx2x brcm cadence cavium cis cpia2
	cxgb3 cxgb4 cypress dabusb dpaa2 dsp56k e100 edgeport emi26 emi62 ene-ub6250
	ess go7007 i915 imx inside-secure intel isci kaweth keyspan keyspan_pda korg
	libertas liquidio matrox mediatek mellanox meson microchip moxa mrvl mwl8k
	mwlwifi myricom netronome nvidia ositech qca qcom qed qlogic r128 radeon
	rockchip rsi rtl8192e rtl_bt rtl_nic rtlwifi rtw88 rtw89 sb16 silabs slicoss
	sun sxg tehuti ti ti-connectivity ti-keystone tigon ttusb-budget ueagle-atm
	vicam vxge yam yamaha"
```

I propose making individual packages for each subdirectory to allow users to opt in to specific subsets of the firmware as needed.

This will likely require a much more advanced configuration generator.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148197
