From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Provide libwpe for webkitgtk in Wayland
Date: Fri, 13 Nov 2020 17:51:22 +0000
Message-ID: <103728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103728
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running in a Wayland environment, webkitgtk needs the libwpe backend to implement accelerated compositing on Wayland. Without this, you can get errors like:

>  Cannot get default EGL display: EGL_BAD_PARAMETER

Webkitgtk is supposed to gracefully disable AC when this happens, but this doesn't appear to be working for me. You can manually disable AC with WEBKIT_DISABLE_COMPOSITING_MODE=1.

See https://gitweb.gentoo.org/repo/gentoo.git/tree/net-libs/webkit-gtk/webkit-gtk-2.28.4.ebuild#n222 for some idea of how Gentoo handles this. In nixpkgs, I think it's a good idea to just provide libwpe everywhere, regardless of whether the user has configured "wayland" or not.

Other discussions:

- https://github.com/reflex-frp/reflex-platform/issues/691
- https://bugs.webkit.org/show_bug.cgi?id=202362
- https://discourse.nixos.org/t/install-nixos-on-laptop-im-failing-hard/6955

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103728
base-commit: c9a919707814d483a19dc143070c709941ec544f
