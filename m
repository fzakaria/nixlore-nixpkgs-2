From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: omit adding `-D_FORTIFY_SOURCE` if it would cause redefinition
Date: Sat, 29 Jul 2023 19:28:41 +0000
Message-ID: <246067.c1656849870@nixpkgs.nixlore.dev>
In-Reply-To: <246067@nixpkgs.nixlore.dev>
References: <246067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246067#issuecomment-1656849870
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too excited about this.  Trying to parse the flags that upstream's build process passes to the wrapper, and then change our behavior based on that... I mean down that path lies madness.

It's a long established principle that conflicting C compiler flags are okay, and later flags supersede earlier flags.  Nixpkgs has always exploited and depended upon this, extensively.

It sounds like all this extra complexity is simply because:

> annoying redefinition warnings it caused

Frankly I think the complexity this adds to `cc-wrapper` is infinitely more annoying.

Better solutions would be:

1. If a package unilaterally sets the hardening flags, get it to not do that (possibly by upstreaming a patch creating an option that says "don't set these flags for me").
2. Turn off the warning.

I think 2 is a good idea in any case.  We use and rely upon the ability to pass flags that override other flags.  It's not a defect; we don't need to be warned when this happens.
