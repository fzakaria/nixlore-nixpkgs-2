From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs: Patch for Linux kernel 5.18
Date: Mon, 04 Jul 2022 01:18:46 +0000
Message-ID: <179402.c1173230848@nixpkgs.nixlore.dev>
In-Reply-To: <179402@nixpkgs.nixlore.dev>
References: <179402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179402#issuecomment-1173230848
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we update 1.8 only? What is with 1.9?

1.9 is a development branch. According to [upstream](https://www.openafs.org/): “OpenAFS 1.9.0 is the first in a series of OpenAFS development releases intended to facilitate testing of new features. It should not be considered production-ready.”

There have been no upstream releases from that branch since 1.9.0. (A 1.9.1 release was cut but never announced.) It’s over a year older than 1.8.8.1. It’s much farther behind on Linux kernel support, and also missing a critical fix that’s needed to allow operation after UNIX timestamp 0x60000000 (2021-01-14 08:25:36 UTC). Porting patches to this release would be a major effort, and that effort would be wasted since we can guarantee nobody is using it.

I’m honestly not sure why we have it in tree. If @spacefrogg has a use case for it, more power to them I guess, but I’m not going to divert my effort into maintaining a development branch when tracking down the right patches for stable is tricky enough.
