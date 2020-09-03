From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup, lvm2, systemd: Break cyclic dependency at a different point
Date: Thu, 03 Sep 2020 18:48:00 +0000
Message-ID: <97008.c686691514@nixpkgs.nixlore.dev>
In-Reply-To: <97008@nixpkgs.nixlore.dev>
References: <97008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97008#issuecomment-686691514
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This probably means that a change like in [f6286de](https://github.com/NixOS/nixpkgs/commit/f6286dea8881e446f33a9b2faca8db43ec55aa45) needs to be made again as well.

If I understand correctly, f6286dea8881e446f33a9b2faca8db43ec55aa45 should simply be reverted now.

Before my change, the problem that it solved was that there are two incompatible copies of `libdevmapper` from the two `lvm2`s in the stage-1 closure, and `dmsetup` might be re-linked against the wrong one.

After my change, there are instead two copies of `libudev` in the closure—but this time I believe they are *compatible*; whether `systemd` is built with `cryptsetup` should not make a difference to `libudev`. (There are also two incompatible copies of `libsystemd-shared` in the closure, but only the right one is ever recursively referenced by the binaries we scan with `find-libs`, so this isn’t a problem.)
