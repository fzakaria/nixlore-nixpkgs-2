From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: 1.25.0+k3s1 -> 1.25.2+k3s1
Date: Sat, 01 Oct 2022 23:21:28 +0000
Message-ID: <193376.c1264506693@nixpkgs.nixlore.dev>
In-Reply-To: <193376@nixpkgs.nixlore.dev>
References: <193376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193376#issuecomment-1264506693
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a ARM64 access to run the k3s check-config?

Yup, it reproes for me by running `k3s check-config` on AWS's arm64 instances (like the `c6g` series).

----

In the v5.15 linux kernel tree, `make defconfig` on x86_64 gives me a `.config` with CGROUP_FREEZER, but doing it on arm I get a config without it.
I'm not sure why it's off by default for arm64, and looking at the git log, I don't see that it ever was on by default, so this doesn't seem like a recent upstream nor nixos kernel config change.

I think that the test might have been failing on arm64 ever since I uncommented that 'check-config' line in https://github.com/NixOS/nixpkgs/pull/182445, and that's what changed rather than something with the kernel or k3s.
I did only test that PR on x86_64, not arm.

To get another datapoint on that, I checked with k3s + linux from the `release-21.11` branch (k3s v1.22.3+k3s1, 5.10.126 kernel), and it also had the same `CONFIG_CGROUP_FREEZER` error in `check-config` on arm64.

I think it's probably easiest and best to skip the 'check-config' part of the test on arm64 for now, and then we can figure out if we should turn it on in the nixos kernel config, and come back to re-enable that bit of the test for arm64 too if it does make sense to turn it on.

------

Did we ever see `check-config` pass on arm64 in the past, or has it failed every time since that got uncommented?

Does skipping that bit on arm sound good to you as the right thing short term?
