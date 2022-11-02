From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: introduce option to control hibernation
Date: Wed, 02 Nov 2022 17:48:31 +0000
Message-ID: <171680.c1301009811@nixpkgs.nixlore.dev>
In-Reply-To: <171680@nixpkgs.nixlore.dev>
References: <171680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171680#issuecomment-1301009811
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ZFS corruption seem caused by either using swap on ZFS (which is not a good idea, see [openzfs/zfs#7734](https://github.com/openzfs/zfs/issues/7734)) or hibernating and importing a pool before resume/swap ([openzfs/zfs#12842 (comment)](https://github.com/openzfs/zfs/issues/12842#issue-1077802751) [openzfs/zfs#12842 (comment)](https://github.com/openzfs/zfs/issues/12842#issuecomment-1030760929)).

Oh I might have inadvertently fixed swap with ZFS on NixOS then. I've patched my local nixpkgs to do the hibernation resuming _before_ doing any zpool imports (which happens in `postDeviceCommands`): https://github.com/infinisil/nixpkgs/commit/448fe5db58cddfcc9258a71ca0c4c11d19ca1ecb

Motivation was not having to enter my ZFS encryption password if I'm restoring from swap anyways. (notably not using swap encryption yet, so ZFS encryption doesn't add much right now), but as far as I can see, that fixes this issue too right?
