From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sat, 05 Dec 2020 17:23:11 +0000
Message-ID: <105846.c739323768@nixpkgs.nixlore.dev>
In-Reply-To: <105846@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#issuecomment-739323768
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe `libplist` changed its `pkg-config` `.pc` file somehow?

Ah yes I guessed right.

https://github.com/libimobiledevice/libplist/releases/tag/2.2.0

This says:

> Rename library and all related files by adding an API version resulting in `libplist-2.0` and `libplist++-2.0`

I suggest:

* Switch `libplist` to use that official release (`master` doesn't seem to have important fixes to justify not using it).
* Patch `libgpod` the same way as Arch does: https://github.com/archlinux/svntogit-packages/commit/18a8dfddeb4215d43c17dd469fa113977cdf0fad#diff-3e341d2d9c67be01819b25b25d5e53ea3cdf3a38d28846cda85a195eb9b7203a
* Update `usbmuxd` (which is also a `libimobiledevice` package) to newer release `1.1.1` which has this compatibility fix: https://github.com/libimobiledevice/usbmuxd/commit/550899aed9402c05ea64788eb8bf3c6f1c9dc29b
