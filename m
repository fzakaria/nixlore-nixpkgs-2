From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Thu, 10 Aug 2023 04:16:30 +0000
Message-ID: <241356.c1672528583@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1672528583
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `pkgs.coreutils` at [the point propsed by xaverdh](https://github.com/NixOS/nixpkgs/blob/bcb02bd1a55d589a813013c9f30d5ae33ee4c09e/nixos/modules/installer/tools/tools.nix#L26) seems to do nothing. It still fails while complaining that rmdir does not exist. But I am very confused, because in my fork, the line with the `rmdir` contains this: `(rmdir "$mountPoint" 2>/dev/null || true)`. Does `||` not apply to a command not being found?
