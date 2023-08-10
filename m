From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Thu, 10 Aug 2023 05:10:20 +0000
Message-ID: <241356.c1672562986@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1672562986
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The script is indeed missing a coreutils dependency. I'm not sure why it would fail on that line, though. There are references to `dirname`, `touch`, `mkdir`, `install`, `rm` (all in coreutils) before that line... It has probably something to do with `nixos-enter`.

The `$system/sw/bin/bash -c` part is executed in `chroot` while the other stuff is not. That is why the other commands don't fail I think
