From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Thu, 16 Sep 2021 18:22:36 +0000
Message-ID: <136340.c921139435@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-921139435
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The ZTS is basically meaningless for us, because the OpenZFS team just tagged the 2.1.1 release which also fails: https://github.com/openzfs/zfs/runs/3624362268
> 
> The NixOS tests on the other hand pass. That should be good enough.

I don't think the NixOS tests are something you should rely on for testing FS correctness.
As for the newest stable release, it seems that the test failing is the exact same as the test failing here. Considering it's a release, it likely works, but I don't think it's a good policy to use commits that don't pass CI, when we know almost nothing about the ZFS internals. I don't see why you think the ZTS is basically meaningless for us, so if every single test fails, does that not mean we shouldn't use it? It is much better to be on the safe side and not use the few commits where the CI fails.
