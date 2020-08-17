From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS fails to build with latest kernel
Date: Mon, 17 Aug 2020 06:43:20 +0000
Message-ID: <91509.c674692995@nixpkgs.nixlore.dev>
In-Reply-To: <91509@nixpkgs.nixlore.dev>
References: <91509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91509#issuecomment-674692995
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I thought ZFS had a build-time check for the kernel version (they still have `Linux-Maximum: 5.6` even in master), but I guess they only print that error message if some interface is found to be missing.

Still, it seems a bit strange to me to ship an unsupported combination (0.8.4 & 5.7) on a stable system, and it looks like the ZFS derivation already contains code for handling such a situation. It seems to me that `incompatibleKernelVersion = "5.7"` should be set for `zfsStable`, in which case users can decide whether to downgrade to 5.6 or opt in to an unsupported combination by using `zfsUnstable`. There’s a good chance that I’m wrong though since I’m still pretty new to Nix.
