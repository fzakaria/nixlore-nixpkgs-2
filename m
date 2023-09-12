From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Tue, 12 Sep 2023 19:22:44 +0000
Message-ID: <252218.c1716291401@nixpkgs.nixlore.dev>
In-Reply-To: <252218@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#issuecomment-1716291401
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some good points, thanks a bunch!

Unfortunately, splitting the derivation up further doesn't seem simple, and I'm not sure it's worth the effort. Their cmake configuration just assumes one install directory where everything is put. We can move stuff apart in `postInstall` , but it seems to be making assumptions about the structure as well, so more patching would be required, and I feel like it would be brittle.

In particular, separating `bin` doesn't seem worth it as it still needs `lib` and is only like 2 MB.
The python lib files need the other lib files.
The cmake files need to be together with the lib files, otherwise they return an error. I haven't checked if only the includes can be separated, but that doesn't seem very useful to me.
Everything but the lib files (and the docs which are now separate) is only like 12 MB in total, whereas the lib itself is already like 150 MB, so it's probably fine.

The plugins are needed because they allow [lazily loading libraries at runtime](https://github.com/PixarAnimationStudios/OpenUSD/blob/release/BUILDING.md#plugin-metadata-location).
I've tried statically linking in the past and ran into runtime issues about them missing, so I think they're important.

The file `pxrConfig.cmake` seems needed in the root directory as otherwise cmake doesn't find it in [module mode](https://cmake.org/cmake/help/latest/command/find_package.html#search-modes), or that's what I assume is the reason.
Maybe my testing methodology was bad.
