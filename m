From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] imake: do not skip Linux* vendor definitions
Date: Tue, 24 Aug 2021 18:11:08 +0000
Message-ID: <135414.c904864657@nixpkgs.nixlore.dev>
In-Reply-To: <135414@nixpkgs.nixlore.dev>
References: <135414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135414#issuecomment-904864657
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly 3 these `nixkpgs` packages override `XAPPLOADDIR`:

```
$ git grep XAPPLOADDIR | cat
pkgs/applications/misc/xcruiser/default.nix:    "XAPPLOADDIR=$(out)/etc/X11/app-defaults"
pkgs/applications/misc/xxkb/default.nix:    "XAPPLOADDIR=${placeholder "out"}/etc/X11/app-defaults"
pkgs/tools/X11/xvkbd/default.nix:    "XAPPLOADDIR=$(out)/etc/X11/app-defaults"
```
