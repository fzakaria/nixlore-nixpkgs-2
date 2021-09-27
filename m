From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Mon, 27 Sep 2021 20:56:37 +0000
Message-ID: <127922.c928271470@nixpkgs.nixlore.dev>
In-Reply-To: <127922@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#issuecomment-928271470
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR error build kernel:
```
  LD [M]  drivers/net/wireless/intersil/hostap/hostap_pci.ko
  LD [M]  drivers/net/wireless/intel/iwlwifi/iwlwifi.ko
  LD [M]  drivers/net/wireless/intersil/orinoco/orinoco.ko
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: drivers/net/wireless/intel/ipw2x00/ipw2100.ko: final close failed: No space left on device
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: drivers/net/wireless/ath/wil6210/wil6210.ko: final close failed: No space left on device
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: final link failed: No space left on device
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/intel/ipw2x00/ipw2100.ko] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/ath/wil6210/wil6210.ko] Error 1
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/broadcom/b43legacy/b43legacy.ko] Error 1
/nix/store/qfb4j7w2fjjq953nd9xncz5mymj5n0kb-bash-5.1-p8/bin/bash: line 1: printf: write error: No space left on device
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/cisco/airo_cs.ko] Error 1
make[3]: *** Deleting file 'drivers/net/wireless/cisco/airo_cs.ko'
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: final link failed: No space left on device
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: final link failed: No space left on device
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: final link failed: No space left on device
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/intel/ipw2x00/ipw2200.ko] Error 1
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/cisco/airo.ko] Error 1
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/broadcom/brcm80211/brcmsmac/brcmsmac.ko] Error 1
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: final link failed: No space left on device
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: final link failed: No space left on device
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/intel/iwlegacy/iwl3945.ko] Error 1
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: final link failed: No space left on device
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/intel/ipw2x00/libipw.ko] Error 1
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: final link failed: No space left on device
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/broadcom/brcm80211/brcmfmac/brcmfmac.ko] Error 1
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/broadcom/b43/b43.ko] Error 1
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: drivers/net/wireless/ath/ath9k/ath9k_htc.ko: final close failed: No space left on device
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/ath/ath9k/ath9k_htc.ko] Error 1
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: final link failed: No space left on device
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/intersil/hostap/hostap_cs.ko] Error 1
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: final link failed: No space left on device
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/ath/ath9k/ath9k_hw.ko] Error 1
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: : drivers/net/wireless/intersil/hostap/hostap.kodrivers/net/wireless/intersil/orinoco/orinoco.ko: final close failed: : final close failed: No space left on deviceNo space left on device

make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/intersil/hostap/hostap.ko] Error 1
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/intersil/orinoco/orinoco.ko] Error 1
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: final link failed: No space left on device
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/intel/iwlwifi/mvm/iwlmvm.ko] Error 1
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: final link failed: No space left on device
make[3]: *** [../scripts/Makefile.modfinal:78: drivers/net/wireless/intel/iwlwifi/iwlwifi.ko] Error 1
make[2]: *** [../scripts/Makefile.modpost:152: __modpost] Error 2
make[1]: *** [/tmp/nix-build-linux-5.12.19.drv-0/linux-5.12.19/Makefile:1450: modules] Error 2
make: *** [../Makefile:215: __sub-make] Error 2
builder for '/nix/store/rjxmmqq2rmp8g2pm8zw05mjji47c1m3q-linux-5.12.19.drv' failed with exit code 2
note: build failure may have been caused by lack of free disk space
error: build of '/nix/store/rjxmmqq2rmp8g2pm8zw05mjji47c1m3q-linux-5.12.19.drv' failed

```
