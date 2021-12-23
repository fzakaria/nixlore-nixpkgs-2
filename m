From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcvt: init at 0.1.1
Date: Thu, 23 Dec 2021 21:50:39 +0000
Message-ID: <151862.c1000537657@nixpkgs.nixlore.dev>
In-Reply-To: <151862@nixpkgs.nixlore.dev>
References: <151862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151862#issuecomment-1000537657
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this belongs into `pkgs/servers/x11/xorg/default.nix` instead like all the other xorg packages.

- In `pkgs/servers/x11/xorg/tarballs.list`, add `mirror://xorg/individual/lib/libxcvt-0.1.1.tar.xz`.
- In `pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl`:
  - At the start of the file, add meson and ninja to the list in `my @missingPCs`.
  - Search for `print "REQUIRES` and add `push @nativeRequires, "meson", "ninja" if $pkg =~ /libxcvt/;` to the block above it.
- Then run `./generate-expr-from-tarballs.pl tarballs.list` to regenerate the list of xorg packages & commit all the changes.
