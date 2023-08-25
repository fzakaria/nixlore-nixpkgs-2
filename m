From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Fri, 25 Aug 2023 11:33:06 +0000
Message-ID: <247766.c1693216781@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1693216781
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built a small set of packages, more observations:

- [x] pkgsCross.aarch64-multiplatform.cairo does not build: `meson.build:384:13: ERROR: Can not run test applications in this cross environment.`
- [x] Vala 0.56.11+ introduces breaking change in [`Gtk.CssProvider.load_from_data`](https://gitlab.gnome.org/GNOME/vala/-/issues/1478) signature, which (at least?) breaks granite7. Since this is needed for gnome-contacts, I probably will bump to 0.56.13 as soon as it is out.
- [x] I plan to split libxml2 to separate PR since it causes a [darwin stdenv rebuild](https://github.com/NixOS/nixpkgs/pull/247766#event-10170110011).
- [x] gst-plugins-good no longer builds because cairo longer propagates libGL, it is unclear for me what can be affected right now other than that ([previous lesson](https://github.com/NixOS/nixpkgs/pull/207821))
- [x] I am aware of new pango release, we probably need to adjust the update script for it to find the bump

For testers who is willing to test this PR by mass building packages (thank you), it is not suggested to start building before all these points are fixed.
