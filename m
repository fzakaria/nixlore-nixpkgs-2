From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cinnamon.cinnamon-common: fix looking-glass dbus service exec path
Date: Fri, 03 Feb 2023 03:45:10 +0000
Message-ID: <214302.patch.be92b3481001@nixpkgs.nixlore.dev>
In-Reply-To: <214302@nixpkgs.nixlore.dev>
References: <214302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214302/commits/be92b3481001ce01a3e50cd3de9a9408a2605f45
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix is only needed for 5.4.12, thus not done on nixos-unstable.
Starting from 5.6.0, this is fixed by https://github.com/linuxmint/cinnamon/commit/b881ad7.
---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 893647541af0..309fd4a3d73d 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -173,6 +173,9 @@ stdenv.mkDerivation rec {
     sed "s| cinnamon-session| ${cinnamon-session}/bin/cinnamon-session|g" -i ./files/usr/bin/cinnamon-session-cinnamon  -i ./files/usr/bin/cinnamon-session-cinnamon2d
     sed "s|/usr/bin|$out/bin|g" -i ./files/usr/share/xsessions/cinnamon.desktop ./files/usr/share/xsessions/cinnamon2d.desktop ./files/usr/share/applications/cinnamon2d.desktop
 
+    # Only needed for cinnamon <= 5.4.12
+    sed "s|/usr/bin|$out/bin|g" -i ./files/usr/share/dbus-1/services/org.Cinnamon.Melange.service
+
     sed "s|msgfmt|${gettext}/bin/msgfmt|g" -i ./files/usr/share/cinnamon/cinnamon-settings/bin/Spices.py
 
     patchShebangs src/data-to-c.pl
