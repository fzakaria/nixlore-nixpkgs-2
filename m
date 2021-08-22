From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: split dev output
Date: Sun, 22 Aug 2021 22:29:29 +0000
Message-ID: <135340.c903339747@nixpkgs.nixlore.dev>
In-Reply-To: <135340@nixpkgs.nixlore.dev>
References: <135340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135340#issuecomment-903339747
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not? Better to split everything feasible in one go.

There is little gain in splitting manpages. They occupy very little disk space and require almost nothing to be processed and read (gunzip and reformat in a clunky CRT screen) by end users.
Doing a quick calculation, `mpv.1.gz` has 220K while `mpv.1` has 696K. Less than an 8-inch dual-sided floppy disk.
On the other hand, `mpv` had 2.6M, and the whole `<hash>-mpv-<version>` has almost 6M, almost evenly divided between `bin/` and `lib/` dirs.

Further, a typical end user expects manpages for the things she installs.
Indeed it is frustrating to `man something` and be replied with `No manual entry for <...>`.
Requiring that a user explicitly installs manpages in order to use them is counterproductive.

Reducing the closure by splitting `lib` is well justified, while the same can't be said about `man`.
