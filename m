From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: remove xdg-utils build dependency as it is wrapped later anyway
Date: Wed, 07 Feb 2024 12:53:57 +0000
Message-ID: <246038.c1931990033@nixpkgs.nixlore.dev>
In-Reply-To: <246038@nixpkgs.nixlore.dev>
References: <246038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246038#issuecomment-1931990033
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some history to this from 2017-2019:
- #4370
- #23518
- #60499
- #43532

> I think we should probably minimize build dependencies as much as possible if it can be wrapped later to avoid cache invalidation.

I agree. The chromium derivation, however, is in a very rough shape.
E.g. `re2` is used as build dependency, but never actually used, since we default to the vendored version.
It will continue to take a long time to clean up the chromium derivation from all the past crimes (/hj).
Thanks for your work and contribution :)

I've tested the build manually. `xdg-*` related things seem to continue to work as expected.

I've seen this PR a while ago, but I unfortunately couldn't find any spare time back then.
Chromium simply hasn't enough maintainers in nixpkgs. Sorry for taking so long to respond, nonetheless.

There is a merge conflict in ` pkgs/applications/networking/browsers/chromium/common.nix ` now.
Can you solve this yourself or do you need any help?

PS @SuperSandro2000: Hope you don't mind, I made the link in your comment a permalink by replacing `main` with `121.0.6167.139` (the latest version currently present in our channels). So when this inevitable blows up again, or someone find this PR for any other reason, it points to the same code revision from when the comment was made. Chromium is a very fast moving code base 🫠
