From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ath11k_pci` crashes on kernel `5.11.13`
Date: Thu, 15 Apr 2021 16:48:18 +0000
Message-ID: <119546.c820577125@nixpkgs.nixlore.dev>
In-Reply-To: <119546@nixpkgs.nixlore.dev>
References: <119546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119546#issuecomment-820577125
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: earlier in the process trying to debug the issue, I had noticed this in the kernel logs:

```
 [ins] ★ ➜ dmesg | grep cfg
[    9.151160] cfg80211: Loading compiled-in X.509 certificates for regulatory database
[    9.153533] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
[    9.154222] cfg80211: failed to load regulatory.db
```

After googling around, I was able to solve this by adding the following to my configuration, and it solved that particular problem:

```
hardware.firmware = with pkgs; [ wireless-regdb ];
```

However, it turns out that if I do *not* add this line to my hardware configuration, I am in fact able to connect to a wifi and have connectivity. Not sure if this should still be considered a bug, but maybe it will help somebody out there experiencing the same issue.
