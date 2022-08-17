From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: unstable-2022-07-24 -> unstable-2022-07-29, refactor
Date: Wed, 17 Aug 2022 16:25:28 +0000
Message-ID: <185866.c1218241409@nixpkgs.nixlore.dev>
In-Reply-To: <185866@nixpkgs.nixlore.dev>
References: <185866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185866#issuecomment-1218241409
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a side note, I found that the current `ble.sh` has a small problem with the `nix develop` command and I made a patch for it. I'll include it in this PR if it's ok.

Honestly, I feel that https://github.com/NixOS/nix/pull/6800 must be the right fix.

I'm afraid that the idea that the attempt to overwrite `EPOCHREALTIME` is for reproducibility purposes, which was presented in the other thread, is totally wrong. It has never worked because just assigning the value to `EPOCHREALTIME` doesn't have any effect in Bash; the variable should be unset prior to the assignment. If the attempt were on purpose, it shouldn't have been left broken. If one would like to freeze the timestamp embedded in the build results, one should actually set the clock of the host container or system. Even if one correctly unsets and resets EPOCHREALTIME, the result of the `date` command or syscalls wouldn't be affected. I must say it is highly uncommon to use Bash's EPOCHREALTIME to retrieve the timing information used for the builds.

In addition, ble.sh uses the dynamical aspect of EPOCHREALTIME for task scheduling. If it becomes constant, `auto-complete` and `menu-filter` will not function as expected. Anyway, I generally believe that trying to unset and reset EPOCHREALTIME to make it constant is wrong. The reason that I make the variable readonly is to prevent other codes from doing something wrong. In the present case, the problem doesn't arise immediately because `nix develop` doesn't unset the variable, but removing the check could allow some other codes unsetting EPOCHREALTIME.
