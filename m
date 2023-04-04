From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: cleanup derivation
Date: Tue, 04 Apr 2023 14:23:44 +0000
Message-ID: <224531.c1496066106@nixpkgs.nixlore.dev>
In-Reply-To: <224531@nixpkgs.nixlore.dev>
References: <224531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224531#issuecomment-1496066106
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every other similar derivation I've seen uses `libsForQt5.callPackage`

And no one explains why those derivations use it, besides "cultural circularity" - aka "because every other similar derivation I have seen uses libsForQt5.mkDerivation".

This phenomenon is more pronounced with packages related to Apple and its incomprehensible APIs, proliferating code like `darwin.apple_sdk_X_Y.callPackage` around toplevel.

Further, "similar" is a dangerously loaded word here. Before #178206, cmake employed `libsForQt5.mkDerivation`.
I can't conceive two more different things that a cute console emulator and a big build system (besides incidentally using Qt to show fancy buttons in an overloaded DE).

> prefers using `rec` rather than `finalAttrs`

Let's go revert #119942 and everything related, then?

>, and I don't see any reason to use `let` just for renaming the dependencies.

The magic word was splicing.

#208264
#204303

> Also, I'm removing `imagemagick` (which does nothing),

This should be in a separate commit, since it changes the expression (besides cosmetic).

> and replacing `ffmpeg_4` with normal `ffmpeg`, which in my testing doesn't cause any problem.

This should be in a separate commit too (same reason as the previous point).

> And finally, alphabetical order.

It was already in alphabetical order - or, more accurate, ascii-betical order, as default of [Emacs commands](https://www.gnu.org/software/emacs/manual/html_node/emacs/Sorting.html).
