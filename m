From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Thu, 18 Aug 2022 15:40:13 +0000
Message-ID: <186963.c1219646253@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1219646253
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's related to #178345 and #185116. You might try this:

```
boot.initrd.systemd.additionalUpstreamUnits = ["initrd-udevadm-cleanup-db.service"];
```

This is also likely to break things in *other* ways, because it doesn't play nice with LVM and LUKS (hence #185116 not being merged), but it could potentially fix the wifi thing?
