From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Tue, 13 Oct 2020 15:28:02 +0000
Message-ID: <99956.c707820474@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-707820474
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with `kile`, is _similar_ to what was fixed here. `kdeApplications` uses `qt514` by default, while `all-packages.nix` uses qt515:

https://github.com/NixOS/nixpkgs/blob/62e614262ad4b9df3d40693350f516794e95ecda/pkgs/top-level/all-packages.nix#L21560-L21569

That's why `kile` ends up with `qt514` packages in `QT_PLUGIN_PATH` and `QML2_IMPORT_PATH` tool in it's wrapper, while it is built with `qt515`.

@piegamesde you should open an issue similar to #99937 but refer to `kdeApplications` instead of `pythonInterpreters` - what @ttuegel did in https://github.com/NixOS/nixpkgs/commit/a1f4287e36daa8ff88c9b71e8999a27582392d07 was as severe as what @FRidh did in https://github.com/NixOS/nixpkgs/commit/3cbcc14eef897607c50be4a9918d88614ea9881e .

Working on this PR took me and @FRidh a full day, I hope it won't take you as long. Good luck.
