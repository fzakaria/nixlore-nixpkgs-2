From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: patch out Exec's absolute path in .desktop file
Date: Sat, 20 Aug 2022 21:45:19 +0000
Message-ID: <186130.c1221414507@nixpkgs.nixlore.dev>
In-Reply-To: <186130@nixpkgs.nixlore.dev>
References: <186130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186130#issuecomment-1221414507
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`obsidian` uses `graphicsmagick`, which has a slightly smaller closure size, if you want to give that a try:

```
: ~/w/v/n/master on master ; nix path-info -Sh .#graphicsmagick
/nix/store/frzi8wipqj8wp2pxdy6q2jdhdfll97da-graphicsmagick-1.3.38        295.5M
: ~/w/v/n/master on master ; nix path-info -Sh .#imagemagick
/nix/store/g61z8zksfsg4d4qnzilslql5nfnhnd2g-imagemagick-7.1.0-46         441.0M
```

https://github.com/NixOS/nixpkgs/blob/12b0f8840fafedbfa498d56e41d1f31d434ede31/pkgs/applications/misc/obsidian/default.nix#L61
