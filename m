From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Thu, 10 Aug 2023 05:08:24 +0000
Message-ID: <241356.c1672561672@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1672561672
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/var/nix/profiles/system/sw/bin/bash: line 10: rmdir: command not found` ah that probably means that we are trying to find `rmdir` in that location inside the chroot mount namespace, not in `PATH`. So the modifications to `PATH` do not propagate there.
