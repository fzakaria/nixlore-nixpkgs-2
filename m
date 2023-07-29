From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linuxManualConfig: revert #221707
Date: Sat, 29 Jul 2023 19:39:13 +0000
Message-ID: <245449.c1656851767@nixpkgs.nixlore.dev>
In-Reply-To: <245449@nixpkgs.nixlore.dev>
References: <245449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245449#issuecomment-1656851767
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there anything blocking us from getting rid of `allowImportFromDerivation` all-at-once by copying `configfile`

Settings from user-provided `.config` files would then not be reflected in `.passthru.config`, which might change the behavior of other packages that inspect that property.

So we would need to drop `.passthru.config` first and see what breaks.

IFD is only forbidden in nixpkgs proper; nothing in nixpkgs uses it except `linux-kernels.customPackage`, which is for use by code outside nixpkgs.  So I don't really see an issue here.  Also since uses of this come from out-of-tree we can't really see what we're breaking here.  This is probably really convenient for people with goofy hardware where they just want to `cat /proc/config.gz` from a vendor-supplied kernel image in order to switch to a nixpkgs-built kernel.
