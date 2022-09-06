From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Tue, 06 Sep 2022 20:17:58 +0000
Message-ID: <170355.c1238608684@nixpkgs.nixlore.dev>
In-Reply-To: <170355@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355#issuecomment-1238608684
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Figuring out what to do about koreader: Is it already broken? Will it be broken by this change? Can we fix it?

The situation with koreader is largely a result of the fact that by using binary packages we are downstream of Debian and inherit their packaging choices.

Upstream pins and vendors the exact fonts they need, as a git submodule, and when you build from source those wind up in the output.

Debian undoes this as part of their packaging.

Then we re-do it as part of our repackaging, but we don't re-do it exactly as upstream intended: instead of putting in the pinned+vendored fonts that upstream intends, we swap in our own `noto-fonts` package.  So when our `noto-fonts` is bumped we're out of sync with what upstream intends.
