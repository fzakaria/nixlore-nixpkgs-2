From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Sat, 05 Sep 2020 09:10:14 +0000
Message-ID: <97051.c687576076@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687576076
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR provides `libudev.pc`.  There's also `udev.pc` and I don't see why it should be provided here, though maybe it wouldn't be hard (I haven't looked).  That's why pointing `udev` attribute to this derivation seems confusing to me.

The `*.pc` files are generally quite indicative of what makes sense to be split (during runtime), and having aliases based on those seem perfectly fine to me, so that packages can express what they need even for derivations that are not split (yet)... though it's perhaps better to avoid cases where we find it very unlikely to split them in the following couple of years.
