From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] dbus: remove assert that breaks systemd = null deep override
Date: Fri, 19 Feb 2021 14:08:43 +0000
Message-ID: <113686.patch.a432d43db23c@nixpkgs.nixlore.dev>
In-Reply-To: <113686@nixpkgs.nixlore.dev>
References: <113686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113686/commits/a432d43db23cbdc9e668748bd7482a25e4bf067f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1fbb13bc85a392bc130487fecbb99c18972b8a24)
---
 pkgs/development/libraries/dbus/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index 3598d8d938e0..7a402e143308 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -12,12 +12,6 @@
 , dbus
 }:
 
-assert
-  x11Support ->
-    libX11 != null && libICE != null && libSM != null;
-
-assert enableSystemd -> systemd != null;
-
 stdenv.mkDerivation rec {
   pname = "dbus";
   version = "1.12.20";
