From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.qtwebengine: Sessions crashes fix
Date: Thu, 08 Oct 2020 17:30:29 +0000
Message-ID: <100041.patch.b206142ec19b@nixpkgs.nixlore.dev>
In-Reply-To: <100041@nixpkgs.nixlore.dev>
References: <100041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100041/commits/b206142ec19b39ada10a6d9d38ec19a9eb83b315
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/pull/99456#issuecomment-703523943
---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 049b0349a4f8..3818135363c8 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -47,6 +47,15 @@ qtModule {
       stripLen = 1;
       extraPrefix = "src/3rdparty/";
     })
+    # Manual backport of patch originally reviewed on
+    # https://chromium-review.googlesource.com/c/chromium/src/+/2153325:
+    # Downstream reference: https://github.com/NixOS/nixpkgs/pull/99456#issuecomment-703523943
+    (fetchpatch {
+      url = "https://code.qt.io/cgit/qt/qtwebengine-chromium.git/patch/?id=4e828b3b";
+      sha256 = "1lzqa7hlw2yns86vq4zz270vf77zk8yql080a0xryw0lds83jviv";
+      stripLen = 1;
+      extraPrefix = "src/3rdparty/";
+    })
   ];
 
   postPatch =
