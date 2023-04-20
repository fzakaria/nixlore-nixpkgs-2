From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: offer Linux kernel DRM circumvention option to enable ZFS on 6.2+
Date: Thu, 20 Apr 2023 07:09:42 +0000
Message-ID: <227165.c1515822257@nixpkgs.nixlore.dev>
In-Reply-To: <227165@nixpkgs.nixlore.dev>
References: <227165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227165#issuecomment-1515822257
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like a better approach is to hold off on shipping these packages for aarch64 until this is fixed upstream rather than effectively re-licensing code under the GPL without permission. This isn't as bad as patching ZFS to report that it is GPL, as suggested at [openzfs/zfs#11357 (comment)](https://github.com/openzfs/zfs/issues/11357#issuecomment-1115486147) but it's definitely not a great idea, IMO.

Well, the code was there at some point. This is not going to be fixed by the kernel upstream in any way atm. (I contacted kernel upstream with no avail).

OpenZFS upstream can reintroduce their own version of the trivial helper, but if, for some reason, there's a treewide change of the semantics of start/end, OpenZFS has to track them.

From a distribution point of view, this change minimize the breakage and the risks for the users.
