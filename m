From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Fri, 04 Sep 2020 17:20:57 +0000
Message-ID: <96005.r482816921@nixpkgs.nixlore.dev>
In-Reply-To: <96005@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#pullrequestreview-482816921
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of fleshing out the options for compression a bit, especially laying the pathway to handling argument escaping properly — big :+1: on that (shame it can't be done without structuredAttrs or some hackery that would blow this out of proportion).

I'm not so sure about forcing referencing a package from a specified set — specifying the compressor when cross-building is already possible by specifying something like `compressor = "${lib.getBin buildPackages.xz}/bin/xz";`, and this approach is more flexible in that it allows using any compressor (as long as it accepts piping from stdin) even if it isn't known to the `makeInitrd` expression.
