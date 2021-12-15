From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wxwidgets: disable webkitgtk on darwin
Date: Wed, 15 Dec 2021 22:50:58 +0000
Message-ID: <150908.patch.e3e8392213a5@nixpkgs.nixlore.dev>
In-Reply-To: <150908@nixpkgs.nixlore.dev>
References: <150908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150908/commits/e3e8392213a56ff2933582219efcbaaa2bf146fa
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxwidgets/3.0/default.nix | 2 +-
 pkgs/development/libraries/wxwidgets/3.1/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wxwidgets/3.0/default.nix b/pkgs/development/libraries/wxwidgets/3.0/default.nix
index 30e807cde057..937aff0d1c9e 100644
--- a/pkgs/development/libraries/wxwidgets/3.0/default.nix
+++ b/pkgs/development/libraries/wxwidgets/3.0/default.nix
@@ -7,7 +7,7 @@
 , libGLU, libGL
 , compat24 ? false, compat26 ? true, unicode ? true
 , withGtk2 ? true
-, withWebKit ? false, webkitgtk
+, withWebKit ? !stdenv.isDarwin, webkitgtk  # Disable webkitgtk on darwin pending #126101
 , AGL, Carbon, Cocoa, Kernel, QTKit
 }:
 
diff --git a/pkgs/development/libraries/wxwidgets/3.1/default.nix b/pkgs/development/libraries/wxwidgets/3.1/default.nix
index cab0197c9390..b90c73e7d5f1 100644
--- a/pkgs/development/libraries/wxwidgets/3.1/default.nix
+++ b/pkgs/development/libraries/wxwidgets/3.1/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
   ] ++ optionals withGtk2 [ gtk2 GConf ]
   ++ optional (!withGtk2) gtk3
   ++ optional withMesa libGLU
-  ++ optional withWebKit webkitgtk
+  ++ optional (withWebKit && !stdenv.isDarwin) webkitgtk # Disable webkitgtk on darwin pending #126101
   ++ optionals stdenv.isDarwin [ setfile Carbon Cocoa Kernel QTKit ];
 
   nativeBuildInputs = [ pkg-config ];
