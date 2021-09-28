From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Tue, 28 Sep 2021 13:11:50 +0000
Message-ID: <127922.c929196157@nixpkgs.nixlore.dev>
In-Reply-To: <127922@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#issuecomment-929196157
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message clearly indicates no space left errors though:

```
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
```

Notice that if TMPDIR can also point to `/run/user/$UID` if you are in a nix-shell, which can be surprising.
