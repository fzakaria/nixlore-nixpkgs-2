From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gfan: fails to build: setoper.h: No such file or directory
Date: Thu, 15 Oct 2020 21:45:57 +0000
Message-ID: <100622.c709607561@nixpkgs.nixlore.dev>
In-Reply-To: <100622@nixpkgs.nixlore.dev>
References: <100622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100622#issuecomment-709607561
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cddlib/cddlib/blob/master/ChangeLog

v0.94k
====================
- header files are now installed to PREFIX/include/cddlib to avoid clashes
  with other libraries.
- configuration file for pkg-config added: assuming cddlib installed in
  <prefix> known to pkg-config, "pkg-config --cflags cddlib" etc will
  work. (Otherwise, one would need PKG_CONFIG_PATH=<prefix>/lib/pkgconfig).

this is the source of the breakage.

https://github.com/cddlib/cddlib/commit/7762b6eddbb7eea6e5bf733afaccb8f6f9c57ec8

this probably breaks everything that uses this library.... lovely!

So, options are fix it  gfan upstream, or patch it in nix??????

https://github.com/cddlib/cddlib/pull/38

has a 41 length thread, where the developers are trying to workout how not to break any application that uses this library and which distro's they want to break.
