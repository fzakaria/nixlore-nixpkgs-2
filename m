From: "linj" <linj.dev@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/ibus: don't use xdg autostart for Gnome
Date: Wed, 08 Jun 2022 11:44:47 +0000
Message-ID: <176881.patch.cdfd2b9f5707@nixpkgs.nixlore.dev>
In-Reply-To: <176881@nixpkgs.nixlore.dev>
References: <176881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176881/commits/cdfd2b9f5707e9698b780f0d6326f232367ad1da
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome uses systemd to start ibus.
---
 nixos/modules/i18n/input-method/ibus.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index c5b0cbc21502..33270707b262 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -23,6 +23,8 @@ let
       Name=IBus
       Type=Application
       Exec=${ibusPackage}/bin/ibus-daemon --daemonize --xim ${impanel}
+      # GNOME will launch ibus using systemd
+      NotShowIn=GNOME;
     '';
   };
 in
