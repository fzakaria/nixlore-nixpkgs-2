From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_netsurf:_3.9_=E2=86=92_3.10?=
Date: Sat, 29 Aug 2020 09:13:08 +0000
Message-ID: <96177.c683262734@nixpkgs.nixlore.dev>
In-Reply-To: <96177@nixpkgs.nixlore.dev>
References: <96177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96177#issuecomment-683262734
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I was too optimistic; it wasn't that easy. I don't think it is possible to get "back" and "forward" buttons working in GTK+2 by icon names due to bidirectional icon handling. This issue is probably related:
https://bugzilla.mozilla.org/show_bug.cgi?id=621962
As noted in patch, it is probably possible to add more icons to menu, but I don't think it is worth doing for legacy code by complicating "happy path" for GTK.

Default "gtk" interface is updated to "gtk3" in `all-packages.nix.

I also removed "Makefile.conf": based on the source code it looks that it accepts only "Makefile.config" file name. Autodetection works fine and GLib version in nixpkgs supports GResource embedding anyway, there is no need in additional override.
