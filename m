From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] texlive: change TeX Live packages into attribute sets instead of lists
Date: Fri, 18 Aug 2023 19:19:26 +0000
Message-ID: <249803.c1684340521@nixpkgs.nixlore.dev>
In-Reply-To: <249803@nixpkgs.nixlore.dev>
References: <249803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803#issuecomment-1684340521
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @xworld21 Is there a plan for backwards compatibility or a migration of user configs?

Good news: emulating `pkgFilter` is feasible, and now sketched in this PR. Same for supporting usages like `lib.head (lib.filter (p: p.tlType == "run") texlive.somePkg.pkgs)`.

In fact, I am going to split the big [WIP] commit into the changes to `build-texlive-packages.nix` (which should remain compatible with the old `texlive.combine`, thanks to the emulated `.pkgs` attribute) and then a change to `texlive.combine`. With some additional tests, we should be able to review each commit more carefully.
