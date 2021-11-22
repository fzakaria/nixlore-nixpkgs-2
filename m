From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Mon, 22 Nov 2021 15:34:04 +0000
Message-ID: <125948.c975647381@nixpkgs.nixlore.dev>
In-Reply-To: <125948@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#issuecomment-975647381
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's very strange. Does git fetch https://github.com/NixOS/nixpkgs pull/146526/head work?

Yes, that worked. Your commit from `qemu-6.2.0` (ded05e005c2f359d79cc88401c98699f0f92ecbd) prevents VMs from getting stuck on bootup when `/dev/kvm` has the wrong permissions, it seems qemu 6.2.0 fixes that issue.

Since the release date for qemu will be December 7 at the earliest I will add a commit here to change change `-cpu` to `qemu64` which can then be reverted as part of https://github.com/NixOS/nixpkgs/pull/146526.

That workaround should fix https://github.com/NixOS/nixpkgs/issues/141596 as well and hopefully qemu 6.2.0 fixes the actual problem there as well.
