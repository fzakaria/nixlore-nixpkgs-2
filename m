From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821ce: patch for 5.19.2 compatibility
Date: Tue, 23 Aug 2022 12:34:27 +0000
Message-ID: <188013.c1224007803@nixpkgs.nixlore.dev>
In-Reply-To: <188013@nixpkgs.nixlore.dev>
References: <188013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188013#issuecomment-1224007803
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
[nix-shell:~/.cache/nixpkgs-review/pr-188013/results/linuxKernel.packages.linux_lqx.rtl8821ce/lib/modules/5.19.2-lqx1/kernel/net/wireless]$ lsmod | grep 88
nls_iso8859_1          16384  1
spl                   114688  6 zfs,icp,zzstd,znvpair,zcommon,zavl

[nix-shell:~/.cache/nixpkgs-review/pr-188013/results/linuxKernel.packages.linux_lqx.rtl8821ce/lib/modules/5.19.2-lqx1/kernel/net/wireless]$ sudo insmod 8821ce.ko

[nix-shell:~/.cache/nixpkgs-review/pr-188013/results/linuxKernel.packages.linux_lqx.rtl8821ce/lib/modules/5.19.2-lqx1/kernel/net/wireless]$ lsmod | grep 88
8821ce               2007040  0
nls_iso8859_1          16384  1
cfg80211             1077248  5 iwlmvm,iwlmei,iwlwifi,mac80211,8821ce
spl                   114688  6 zfs,icp,zzstd,znvpair,zcommon,zavl
```

Working from a 5.19.2 kernel.
