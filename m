From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] dbus-broker: 29 -> 31, use external c-util dependencies
Date: Sat, 14 May 2022 11:44:12 +0000
Message-ID: <173007.patch.6c28b4dfc827@nixpkgs.nixlore.dev>
In-Reply-To: <173007@nixpkgs.nixlore.dev>
References: <173007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173007/commits/6c28b4dfc8273a5753d6f8269ebfab19a4756212
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/dbus-broker/default.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/dbus-broker/default.nix b/pkgs/os-specific/linux/dbus-broker/default.nix
index b7e0a6b61586..52ad44b8f1e3 100644
--- a/pkgs/os-specific/linux/dbus-broker/default.nix
+++ b/pkgs/os-specific/linux/dbus-broker/default.nix
@@ -1,19 +1,22 @@
 { lib, stdenv, fetchFromGitHub, docutils, meson, ninja, pkg-config
-, dbus, linuxHeaders, systemd }:
+, dbus, linuxHeaders, systemd
+, c-stdaux, c-list, c-utf8, c-rbtree, c-shquote, c-ini, c-dvar }:
 
 stdenv.mkDerivation rec {
   pname = "dbus-broker";
-  version = "29";
+  version = "31";
 
   src = fetchFromGitHub {
-    owner  = "bus1";
-    repo   = "dbus-broker";
-    rev    = "v${version}";
-    sha256 = "1abbi8c0mgdqjidlp2wnmy0a88xv173hq88sh5m966c5r1h6alkq";
-    fetchSubmodules = true;
+    owner = "bus1";
+    repo = "dbus-broker";
+    rev = "v${version}";
+    sha256 = "1v904wcf4wsysagbg02177slwaqh1ps1qqa2ayab8ljxdv0bbnvx";
   };
 
-  nativeBuildInputs = [ docutils meson ninja pkg-config ];
+  nativeBuildInputs = [
+    docutils meson ninja pkg-config
+    c-stdaux c-list c-utf8 c-rbtree c-shquote c-ini c-dvar
+  ];
 
   buildInputs = [ dbus linuxHeaders systemd ];
 
