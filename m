From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] kde/gear: apply suggestions from code review
Date: Thu, 21 Apr 2022 15:50:22 +0000
Message-ID: <169600.patch.5223d2c13b77@nixpkgs.nixlore.dev>
In-Reply-To: <169600@nixpkgs.nixlore.dev>
References: <169600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169600/commits/5223d2c13b7705b54430026df3ea432ef3256984
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/kde/kaddressbook.nix         | 1 +
 pkgs/development/libraries/mimetic/default.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kaddressbook.nix b/pkgs/applications/kde/kaddressbook.nix
index 4ab0721de1af..6080ad5db34b 100644
--- a/pkgs/applications/kde/kaddressbook.nix
+++ b/pkgs/applications/kde/kaddressbook.nix
@@ -22,6 +22,7 @@ mkDerivation {
     kxmlgui libkdepim libkleo mailcommon pimcommon prison qgpgme qtbase
   ];
   postInstall = ''
+    # added as an include directory by cmake files and fails to compile if it's missing
     mkdir -p "$out/include/KF5"
   '';
 }
diff --git a/pkgs/development/libraries/mimetic/default.nix b/pkgs/development/libraries/mimetic/default.nix
index 839643887c01..5a965c3d7d92 100644
--- a/pkgs/development/libraries/mimetic/default.nix
+++ b/pkgs/development/libraries/mimetic/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
       url = "https://github.com/tat/mimetic/commit/bf84940f9021950c80846e6b1a5f8b0b55991b00.patch";
       sha256 = "sha256-1JW9zPg67BgNsdIjK/jp9j7QMg50eRMz5FsDsbbzBlI=";
     })
-  ] ++ lib.optional stdenv.isAarch64 [ ./narrowing.patch ];
+  ] ++ lib.optional stdenv.isAarch64 ./narrowing.patch;
 
   meta = with lib; {
     description = "MIME handling library";
