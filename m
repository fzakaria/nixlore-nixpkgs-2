From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RetroArch UI missing icons / looks ugly
Date: Sun, 18 Dec 2022 12:50:19 +0000
Message-ID: <206696.c1356791568@nixpkgs.nixlore.dev>
In-Reply-To: <206696@nixpkgs.nixlore.dev>
References: <206696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206696#issuecomment-1356791568
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the flatpak also require manual download? I don't remember doing that.

Not sure, but it is not like shipping without assets is unexpected behavior. AFAIR Android builds are like this, or used to be at least.

There is even a prompt at the first run saying you do to this, so upstream fully expects that some releases will not include assets.

> IMHO it's strange (and annoying) to have to manually complete the program install like that though.

It is not like I am against shipping assets though. The refactor in https://github.com/NixOS/nixpkgs/pull/198271 was originally done so we could support adding more files inside the wrapper (now done with `symlinkJoin`), and this could support the assets case.

However we still need to patch the `retroarch` derivation so it points inside `symlinkJoin` path, and this gets pretty messy (the reason why `retroarchBare` itself still depends on `libretro-core-info` instead being done inside the wrapper).

If you can think a way to get out of this mess, I would be happy to review/merge your solution.
