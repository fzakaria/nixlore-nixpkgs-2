From: "StollD" <StollD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPTSD commands missing, and `/dev/ipts/0` does not exist when building with surface pro kernel
Date: Mon, 17 Jul 2023 10:50:54 +0000
Message-ID: <240612.c1637878846@nixpkgs.nixlore.dev>
In-Reply-To: <240612@nixpkgs.nixlore.dev>
References: <240612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240612#issuecomment-1637878846
X-GitHub-Login: StollD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, iptsd maintainer here.

The issue in the OP comes from using an old version of iptsd with a newer version of the kernel driver. At the start of the year, we switched from a custom userspace API to a HID based API, which allows supporting different kernel drivers for different Surface models with the same iptsd build.

To prevent this, you would have to update iptsd in lockstep with the kernel driver (e.g. our patchset). Which is pretty much what we do, since iptsd is more an extension of the kernel driver running in userspace than a standalone program. However, since the HID API seems to work very well for our purposes, this should not happen again.

Our patchset made the switch to the new API at 6.1, so you need one of the following combinations:

* kernel >= 6.1 with the linux-surface patchset and iptsd 1.0.0
* kernel <= 6.0 with the linux-surface patchset and iptsd 0.5.1

The second option only properly supports devices up to the Surface Pro 7, while the first one also supports newer devices.
