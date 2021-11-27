From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Sat, 27 Nov 2021 09:53:55 +0000
Message-ID: <147557.c980533497@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-980533497
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you miss `chromium` (and `ungoogle-chromium`)?

Ah, added it now (but did not test)



> Btw arch instead reads the flags from a file https://github.com/archlinux/svntogit-community/blob/packages/electron/trunk/electron-launcher.sh
> 
> and for chrom* https://wiki.archlinux.org/title/Chromium#Making_flags_persistent

Hmm that's a good idea, we can do that too. It would mean adding a --run to makeWrapper that sources a generic electron-loading script that defines extra flags.

However, instead of putting a single simple env var, users would have to put a complex line  in all those config files. We could have a generic fallback config, but still.
