From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Sun, 12 Sep 2021 07:26:28 +0000
Message-ID: <136340.c917575220@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-917575220
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This thread awfully sounds like

> I deliberately installed something marked as unstable which turned out to be unstable and now I am mad.

If you don't want an unstable version, don't use `zfsUnstable`.

As adisbladis has already mentioned, the test failures are most likely spurious since the patch where they don't pass only applies to FreeBSD.

The reason why `latestCompatibleLinuxPackages` was not bumped is that even the unstable version is *not* officially compatible with Linux 5.14. Please refer to the entry `Linux-Maximum` in https://github.com/openzfs/zfs/blob/master/META. This is the *only* authoritative source on Linux compatibility.

BTW, when the kernel is not compatible, ZFS is only marked as broken, so it will still be possible to build and run it by setting `NIXPKGS_ALLOW_BROKEN=1` or `config.allowBroken = true`, see https://nixos.org/manual/nixpkgs/stable/#sec-allow-broken

I'm therefore voting to close this PR.
