From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clementine: add stuff not found by config
Date: Sun, 02 May 2021 11:08:35 +0000
Message-ID: <121493.patch.13186d181068@nixpkgs.nixlore.dev>
In-Reply-To: <121493@nixpkgs.nixlore.dev>
References: <121493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121493/commits/13186d181068a16d08944292f877219975aa3b98
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/clementine/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index e58a8c2a6259..4184f0eea8cb 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -34,6 +34,15 @@
 , config
 , makeWrapper
 , gst_plugins
+
+, util-linux
+, libunwind
+, libselinux
+, elfutils
+, libsepol
+, orc
+
+, alsaLib
 }:
 
 let
@@ -66,6 +75,13 @@ let
     cmake
     pkg-config
     makeWrapper
+
+    util-linux
+    libunwind
+    libselinux
+    elfutils
+    libsepol
+    orc
   ];
 
   buildInputs = [
@@ -90,6 +106,8 @@ let
     qttools
     sqlite
     taglib
+
+    alsaLib
   ]
   ++ lib.optionals (withIpod) [ libgpod libplist usbmuxd ]
   ++ lib.optionals (withMTP) [ libmtp ]
