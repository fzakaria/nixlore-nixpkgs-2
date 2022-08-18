From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Thu, 18 Aug 2022 19:31:45 +0000
Message-ID: <186963.c1219872119@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1219872119
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried:
```
boot.initrd.systemd.additionalUpstreamUnits = ["initrd-udevadm-cleanup-db.service"];
```
but it didn't work and the logs are mostly the same so I'm not posting them.

My weak undertanding of the situation is that, in stage1, the activation script triggers the wifi driver to load, but at this stage (before the pivot_root), the kernel looks for the firmware in the wrong directory.
