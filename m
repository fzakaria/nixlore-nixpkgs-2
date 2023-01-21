From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfs:_2.1.7_=E2=86=92_2.1.8?=
Date: Sat, 21 Jan 2023 14:10:32 +0000
Message-ID: <211886.c1399258860@nixpkgs.nixlore.dev>
In-Reply-To: <211886@nixpkgs.nixlore.dev>
References: <211886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211886#issuecomment-1399258860
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commit and title are using wrong version numbers

~~How? This is the the commit that moves OpenZFS from v2.1.17 to v2.1.18.~~

>  I'd also recommend this be two commits. One to bump the versions, the other to change the default kernel.

There is [no existing precedence for this](https://github.com/NixOS/nixpkgs/commits/master/pkgs/os-specific/linux/zfs/default.nix)--only Linux kernel drops for when they are deprecated. Part of the 2.1.18 upgrade is support for a later maximum kernel so the version bump should be implied. The variable is called `latestCompatibleLinuxPackages` so using anything other than the latest compatible would make the commit misleading--if you want to use a lesser kernel, it's still supported.

For further reference, look at the previous [2.1.16 → 2.1.17 commit](https://github.com/NixOS/nixpkgs/commit/782d97768bcd30777187ad71b120d05ee81bb793)
