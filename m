From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add withSystemd option
Date: Tue, 02 Aug 2022 21:55:16 +0000
Message-ID: <161005.c1203251886@nixpkgs.nixlore.dev>
In-Reply-To: <161005@nixpkgs.nixlore.dev>
References: <161005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161005#issuecomment-1203251886
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nixos way to do this is to boot into a nixos live iso

Except that you can't fit a spare nixos live iso into a 16Mbyte SPI flash chip (i.e. where the bootloader is). :smiley: 

I've also been burned way too many times by my "recovery disk" getting out of sync with the state of my system.  Backwards-incompatible changes to LVM, btrfs, etc.  This is a particular concern with machines that are extremely locked-down or accessed remotely -- where "just plug in a different thumbdrive" isn't an option.

Having the rescue system be part of the ordinary boot process eliminates this problem.
