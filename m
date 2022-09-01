From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildGoModule`: Binaries are not stripped by default. Proposal to add `-s -w` ldflags by default
Date: Thu, 01 Sep 2022 19:06:14 +0000
Message-ID: <177698.c1234673373@nixpkgs.nixlore.dev>
In-Reply-To: <177698@nixpkgs.nixlore.dev>
References: <177698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177698#issuecomment-1234673373
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing these flags still seems to cause bigger binaries on linux?

If I'm correctly understanding the point you're trying to make: yes, that's to be expected, as [we only strip debug symbols by default](https://github.com/NixOS/nixpkgs/blob/1d299192efc64faa07aa1f15b9afb3ea2fdbfe2a/pkgs/build-support/setup-hooks/strip.sh#L33) (as opposed to stripping all symbols).

If you manually run `strip` on a copy of a binary made without those ldflags, the size should be closer (if not the same) to the binaries made with them.

We can set `stripDebugFlags` to `-s` (note the lowercase) by default in `buildGo{Module,Package}` to get parity with setting the flags.
