From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_qgnomeplatform:_0.8.4_=E2=86=92_0.9.1?=
Date: Mon, 24 Jul 2023 13:39:45 +0000
Message-ID: <245166.c1647937013@nixpkgs.nixlore.dev>
In-Reply-To: <245166@nixpkgs.nixlore.dev>
References: <245166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245166#issuecomment-1647937013
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah forgot to test Pantheon...

### Pantheon

GSettings backend is used.

elementary provides gtk.css & gtk-dark.css for each of their themes, and does not have theme which has `-dark` in its name. And it use `io.elementary.settings-daemon.prefers-color-scheme` to manage color scheme, so fcitx5-config-qt is always light for me unless I start to set `QT_STYLE_OVERRIDE`.

https://github.com/NixOS/nixpkgs/assets/20080233/f6733cc5-6d85-4361-b7a7-c9a31c27937a

---

I think I would consider (at least) the cinnamon one as a blocker, since the default experience is not good :upside_down_face: (Luckily since qgnomeplatform is shipped by default on Fedora Cinnamon, I think doing tests shouldn't be hard...)

Edit: ~~Oh a bad (good?) news is Fedora Cinnamon 38 does not ship xdg-desktop-portal-xapp by default (it does have cinnamon 5.8 after upgrade), it has to be manually installed so I don't think many Fedora users are affected...~~ They are affected since it is the gsettings backend...
