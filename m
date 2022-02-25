From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Fri, 25 Feb 2022 16:07:32 +0000
Message-ID: <160462.c1050985684@nixpkgs.nixlore.dev>
In-Reply-To: <160462@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#issuecomment-1050985684
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more pondering on where to draw the line with "adding built-in support for `xdg-open`" vs "expecting users to install it system-wide instead", I have formed an opinion I'd like to share and receive some feedback on.

1. If a program's binary/source hard-codes references to `xdg-open` (expecting it to be in PATH), I vote for "packing it into" the nixpkgs derivation(s) in question. Ref. making it "hermetically sealable".

   (As also done here in nixpkgs for the instant messaging application Slack).
1. I may have misunderstood/be mistaken in my previous assumption (the one immediately above), and the hard-coding of `xdg-open` is more akin to a "`dbus-like` invocation" (not a `$PATH` expectation). If so, then I agree that it's better to let the users decide for themselves if they want to make use of `xdg-utils`' `xdg-open` or something else.

But my 2nd. point above (which assumes the basis for 1. wrong) presumes that this "`dbus-like` invocation" is also _sufficiently_ standardized (the way to invoke it through the invocation of `xdg-open` that is). Because if it isn't, I don't see any cleaner solution than just packing `xdg-open` into the derivation (for now, until that gets standardized) .

`xdg-open` was supposed to allow people to re-direct invocations to programs of their own choice, no?

Doesn't make that much sense for me for there to be a `dbus-like` system in place, unless it's specifically intended for segmented/portaled/flatpak like systems. _Iff_ it is specifically intended for such systems, I argue (with my limited understanding/knowledge) that it makes more sense for flatpak and their like to "own" the responsibility of the required compatibility layer.

Anyone agree/disagree/have thoughts to share on that?

EDIT: Minor grammar/punctuation nitpicks.
