From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: stable supports up to Linux 6.4
Date: Thu, 27 Jul 2023 16:01:01 +0000
Message-ID: <245561.c1653910335@nixpkgs.nixlore.dev>
In-Reply-To: <245561@nixpkgs.nixlore.dev>
References: <245561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245561#issuecomment-1653910335
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I'm comfortable marking zfs for support higher than what upstream does. While 2.1.12 has fixes for 6.4, for whatever reason upstream did not mark it as supported. Even the first two RC's of 2.2 are only 6.3, but I hope that to change for the next release.

Given the unpredictability on when a kernel will be downgraded, what if instead we remove `latestCompatibleLinuxPackages` completely? Users can always manually pin to a specific kernel version, and this is what I do to avoid downgrading. Then when that kernel support is dropped they will have to make an explicit choice to downgrade, switch to zfs-unstable, wait for zfs to officially support the version they're on, or other alternatives which are the user's responsibility..

As @RaitoBezarius points out, users who are more concerned about stability likely should stay on LTS if at all possible.
