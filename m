From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Wed, 15 Sep 2021 21:20:28 +0000
Message-ID: <136340.c920391182@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-920391182
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, we also do `nixUnstable` updates only if they're perfectly fine. Also, as said in the OP, there's an explicit definition of when zfsUnstable is supposed to be bumped!

I completely agree that we shouldn't bump it to a version that clearly doesn't pass the test suite. This is an oversight, which somebody should have noticed before the previous PR for `zfsUnstable` was merged. However, I don't think that that means that an unstable package should use stable revisions. We should bump `zfsUnstable` to e.g. https://github.com/openzfs/zfs/commit/6954c22f35cc8182f76bd18ab259a7d3eaf40b65, for which the tests pass.

However, I still think adding a new `zfsNewer` attribute or similar might be a good idea, but I don't use ZFS myself personally.
