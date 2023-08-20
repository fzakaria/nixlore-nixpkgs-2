From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Sun, 20 Aug 2023 11:50:53 +0000
Message-ID: <249243.r1585879811@nixpkgs.nixlore.dev>
In-Reply-To: <249243@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#pullrequestreview-1585879811
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is nice!

> One somewhat annoying result of this is that it will give quite useless locations for mkRenamedOptionsModule (pointing to the definition of lib.setAttrByPath)

> OK, I found another bug: cleverly defined options such as programs.firefox.nativeMessagingHosts.ff2mpvand services.thanos.query.query.max-concurrent from dynamically generated modules have a null location.

I think it would be great to have a `mkOption` argument to set the option location manually for such cases. It could later be enforced by the manual build for all options to have a location. But this could be a future PR.

> I think the most useful thing to do is to just use the old file name as a fallback and either: `{file = "blah.nix"; line = 1; column = 1;}`, or `{file = "blah.nix"; line = null; column = null;}`. Thoughts on which one is a better idea?

The latter definitely, otherwise it's not distinguishable whether the location was determined or not.

In addition, this could benefit from a bit more testing :)
