From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/kernel: include nvme kmod by default
Date: Mon, 11 Sep 2023 09:59:49 +0000
Message-ID: <254412.c1713567227@nixpkgs.nixlore.dev>
In-Reply-To: <254412@nixpkgs.nixlore.dev>
References: <254412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254412#issuecomment-1713567227
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the comment above in this file indicates that everyone would be generating config based on the nixos installer

I've seen it suggested before to re-run `nixos-generate-config` periodically, e.g. when changing hardware and take the hardware-config from that, but I don't think that reflects the reality of how people operate nixos.

IMO we shouldn't include modules for "special" hardware, like `pata_marvell` or `sata_uli` by default, but the generic drivers like `ahci` or `nvme` are fine, but I'm open to discussions on that.
Maybe we should just make this change (add `nvme` & drop all the legacy things (seriously, who needs `pata_marvell`?)), with a condition on `stateVersion` and put it in the release notes.
