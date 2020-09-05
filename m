From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Sat, 05 Sep 2020 10:00:09 +0000
Message-ID: <97051.c687582830@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687582830
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andersk I don't really understand your comment. Why couldn't we (re-)symlink `libudev.so.1` inside the systemd derivation to the `udev.lib` location? Why would we need this in first place? Other applications wanting to link against `libudev.so` could just ask pkgconfig, and get a location from the `udev.lib` output back?
> If we need to still provide symlinks, why would they be incompatible?

Perhaps you are reading the opposite of what I wrote? I said exactly that we *can* make such a symlink because the two `libudev.so.1`s are *compatible*. This is why it *does* makes sense to split off a `libudev` derivation.

This `libudev.so.1` symlink would also work with a `udev` derivation, but other things don’t:

> On the other side, why do we need to provide `libsystemd-shared-246.so` in any `udev` output? Reading [#97051 (comment)](https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687133750), ninja might need to intermediately compile `libsystemd_static` to produce `libudev.so.1`, but the `libsystemd.a` file shouldn't need to be in the `udev` output, should it?

The `systemd-udevd` and `udevadm` binaries link against `libsystemd-shared-246.so`—you can see this with `ldd`. AFAIK, the `libsystemd-shared-246.so` from a `udev` derivation would *not* be compatible with the `libsystemd-shared-246.so` from a `systemd` derivation. (Unless we gave it the same build inputs as `systemd`, but then we can’t break the cycle, which I thought was the whole point.) This is why it does *not* make sense to split off a `udev` derivation.

(Sorry if the emphasis and repetition comes across as patronizing…there are certainly things I could be wrong about here, but I want to make sure we’re communicating correctly so we can figure out where that might be.)
