From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with ATK & AT-SPI merger?
Date: Mon, 07 Nov 2022 03:02:26 +0000
Message-ID: <176156.c1305017330@nixpkgs.nixlore.dev>
In-Reply-To: <176156@nixpkgs.nixlore.dev>
References: <176156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176156#issuecomment-1305017330
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Several accessibility-related projects have been merged into a single repository.

This is really unfortunate and seems rushed.

Their goal is admirable:

> Remove all the hand-written DBus code in at-spi2-core; replace with gdbus as generated from the XML files.

... but until they finish doing that, they're forcing everything downstream of gtk3 (and even gtk2!) to use that scary code that needs to be removed.  ATK is a hard, non-disableable dependency of gtk2 and later, and now so is at-spi2-core.

That really seems like a step backwards.  Personally I'll be pinning ATK to 2.44.1 until they release a version that takes the compensating two steps forward.
