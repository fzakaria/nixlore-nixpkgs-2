From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi device tree overlays do not apply on 21.05
Date: Thu, 10 Jun 2021 07:46:41 +0000
Message-ID: <125354.c858394910@nixpkgs.nixlore.dev>
In-Reply-To: <125354@nixpkgs.nixlore.dev>
References: <125354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125354#issuecomment-858394910
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't - this package contains important files for correct Rasberry Pi hardware support.

I never needed anything from it for correct Pi support.

If you use overlays maintained by vendor (RPi foundation) and their fork of Linux in form `linuxPackages_rpiX` and their custom bootloader you *should* also use `config.txt` and their custom mechanism of applying overlays.

IMHO none of these things have their place in `nixpkgs` and would be better if they were part of e.g. `nixos-hardware` (or ideally not existed at all).

It was probably a mistake to make the mechanism compatible with binary RPi specific overlays since it only creates trouble. It's also trivial to grab a DTS file, adjust compatible string and use the NixOS mechanism.

As I've said before - suggestions to improve the situation welcome but please stop repeating "This is a bug in nixpkgs" since that doesn't help at all.
