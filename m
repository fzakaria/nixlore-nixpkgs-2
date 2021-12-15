From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: new option unsafeDisableVersionCheck
Date: Wed, 15 Dec 2021 08:34:55 +0000
Message-ID: <150580.c994494181@nixpkgs.nixlore.dev>
In-Reply-To: <150580@nixpkgs.nixlore.dev>
References: <150580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150580#issuecomment-994494181
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accepting _all_ version checks seems risky to me. I often run a `nix flake update` and directly rebuild my system without really checking which packages changed and why. If there would a a new kernel version that is completely incompatible with zfs, this approach would put me at a very high risk of getting ZFS corrupted.

May I suggest a less liberal way of bypassing this check with an option `zfs.allowUnsopportedKernelVersion = "5.15"`. This way, users can accept the risk for a single kernel minor version.

On the other hand: I ~~think~~ hope users willing to risk the integrity of their system by combining very fresh kernel versions with ZFS are also capable enough to add an override to their systems disabling the check as they like.
