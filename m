From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Fri, 04 Sep 2020 17:29:45 +0000
Message-ID: <96005.c687284458@nixpkgs.nixlore.dev>
In-Reply-To: <96005@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#issuecomment-687284458
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not so sure about forcing referencing a package from a specified set — specifying the compressor when cross-building is already possible by specifying something like `compressor = "${lib.getBin buildPackages.xz}/bin/xz";`, and this approach is more flexible in that it allows using any compressor (as long as it accepts piping from stdin) even if it isn't known to the `makeInitrd` expression.

The problem is that the compressor is needed at build time, as well as potentially at run time for the initrd secrets system. Would the user have to manually set a second option with the host version of the package?
