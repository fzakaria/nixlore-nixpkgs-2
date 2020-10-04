From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE "Switch User" menu item and lock screen button no longer present after systemd 246 update
Date: Sun, 04 Oct 2020 11:29:55 +0000
Message-ID: <98141.c703241670@nixpkgs.nixlore.dev>
In-Reply-To: <98141@nixpkgs.nixlore.dev>
References: <98141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98141#issuecomment-703241670
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somebody on the Arch bug tracker isolated this change to `systemd`: https://github.com/systemd/systemd-stable/commit/8f8cc84ba4612e74cd1e26898c6816e6e60fc4e9

It seems that the problem is not just systemd, but the combination of systemd and SDDM.

EDIT: I dug into the systemd code some more. A significant finding is that the `CanMultiSession` property is _hidden_ after the commit above. I made a quick patch to un-hide the property; this is somewhat simpler than trying to revert the entire commit. Now I just have to rebuild my entire system.
