From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qt5.qtwebengine: fix Qt version number in cmake
Date: Sun, 12 Mar 2023 20:52:23 +0000
Message-ID: <220893.patch.8df017265efe@nixpkgs.nixlore.dev>
In-Reply-To: <220893@nixpkgs.nixlore.dev>
References: <220893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220893/commits/8df017265efe4ca8f51fc3765a23324510d16ab3
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously fixed in 97904f8424ccbba6de4ae63e7e97c2c4edf65567
and #118084, but the fix was only applied to linux platforms.

This fixes libraries that depend on qtwebengine under darwin platforms.
---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index bebfe37f686e..60899e50535f 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -221,6 +221,7 @@ qtModule {
     Prefix = ..
     EOF
 
+  '' + ''
     # Fix for out-of-sync QtWebEngine and Qt releases (since 5.15.3)
     sed 's/${lib.head (lib.splitString "-" version)} /${qtCompatVersion} /' -i "$out"/lib/cmake/*/*Config.cmake
   '';
