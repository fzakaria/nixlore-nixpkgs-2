From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect tests fail for non-sandboxed, non-NixOS builds due to system()
Date: Wed, 23 Mar 2022 18:51:08 +0000
Message-ID: <164754.c1076701796@nixpkgs.nixlore.dev>
In-Reply-To: <164754@nixpkgs.nixlore.dev>
References: <164754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164754#issuecomment-1076701796
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something like (if which sh does not start with $store_root) might work. Note that the prefix is not / should not be hardcoded.

I don't think that will work.  Even without the sandbox, nix still removes `/bin` from the `$PATH` and puts `/nix/store/...-bash/bin/` in there instead.

The problem is that `glibc`'s `system()` call is hardwired to use `/bin/sh`.  This is actually part of the POSIX specification.  Guix patches glibc, but that raises a whole bunch of other tricky issues.  Nixpkgs decided not to patch glibc -- it uses a sandbox instead, but that only works on Linux, on certain platforms, and when the nixpkgs daemon is started as `root` (or has access to a suid-root sandboxing binary).  There are pros and cons of either approach here.

There are some details here: https://github.com/NixOS/nixpkgs/issues/236

~~I'm having trouble finding the other bug that dealt with this; it had more detail.~~  Here it is: https://github.com/NixOS/nixpkgs/issues/1434

However I think that because nixpkgs does *not* patch glibc, it needs to give derivations some kind of signal that "hey, `system()` is broken, do not freak out if it doesn't work".  This is needed on non-Linux-{amd64,arm64,arm32} platforms and on unprivileged-user installs, since the sandbox doesn't work in those cases.
