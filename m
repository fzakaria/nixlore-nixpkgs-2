From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Sun, 12 Sep 2021 10:19:48 +0000
Message-ID: <136340.c917606891@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-917606891
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gotta say, I'm not a big fan of polemic arguments such as `I deliberately installed something marked as unstable which turned out to be unstable and now I am mad.`

Please do not forget that we're **not** talking about a user-space application where being unstable can become slightly tedious, but about a file-system. Which is also why I'd strictly advice against setting `config.allowBroken` here.

> If you don't want an unstable version, don't use zfsUnstable.

This isn't necessarily true, on 21.05 we have `zfsUnstable` explicitly set to `2.1.0` because it's needed to have a ZFS working with 5.13 (IIRC), but 2.1.0 has a few small breaking changes which is why zfsStable is still 2.0.x. I agree that the situation isn't ideal of course, but this isn't a universally true.

Also, for a file-system that's part of the official package-set of a Linux distro, I'd expect a certain degree of stability, even though there's a higher risk of problems arising (which is why we rely on upstream's test suite).
