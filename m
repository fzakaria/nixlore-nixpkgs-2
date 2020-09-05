From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Sat, 05 Sep 2020 21:10:48 +0000
Message-ID: <97051.c687663662@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687663662
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk right - splitting systemd-udevd from systemd won't probably work, and not sure how `udevadm` interacts with systemd (and whether it's worth digging into it).

So after a second thought, calling this other derivation `libudev` would make sense - but it should really be its own derivation (only sharing `src` and patches with the systemd expression) - and we should check all current `udev=systemd` `buildInputs` in other packages, to see if those can be replaced with `libudev`.
