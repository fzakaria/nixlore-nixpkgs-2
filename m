From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-wl-dkms
Date: Tue, 27 Dec 2022 01:29:19 +0000
Message-ID: <155642.c1365541599@nixpkgs.nixlore.dev>
In-Reply-To: <155642@nixpkgs.nixlore.dev>
References: <155642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155642#issuecomment-1365541599
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just converted my 2009 Macbook from Arch. Its wifi was working fine for years with `broadcom-wl-dkms`, not working with:

```
boot = {
    kernelModules = [ "kvm-intel" "wl" "b43" ];
    extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
};
```

The respective `wpa_supplicant` journald entry is spammed with `CTRL-EVENT-SCAN-FAILED ret=-22 retry=1`.

```console
$ sudo dmesg | grep -i wireless
[   19.357094] eth0: Broadcom BCM432b 802.11 Hybrid Wireless Controller 6.30.223.271 (r587334)
```
