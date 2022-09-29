From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] zint: fix build with qt 6.4
Date: Thu, 29 Sep 2022 12:12:12 +0000
Message-ID: <193511.patch.d3d06877baa1@nixpkgs.nixlore.dev>
In-Reply-To: <193511@nixpkgs.nixlore.dev>
References: <193511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193511/commits/d3d06877baa10cd337c1db5c73f3fb275bcf7cf6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zint/default.nix   |  2 ++
 pkgs/development/libraries/zint/qobject.patch | 12 ++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/libraries/zint/qobject.patch

diff --git a/pkgs/development/libraries/zint/default.nix b/pkgs/development/libraries/zint/default.nix
index ae5582f4d3be..fc6fd501c4d8 100644
--- a/pkgs/development/libraries/zint/default.nix
+++ b/pkgs/development/libraries/zint/default.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-ozhXy7ftmGz1XvmF8AS1ifWJ3Q5hLSsysB8qLUP60n8=";
   };
 
+  patches = [ ./qobject.patch ];
+
   outputs = [ "out" "dev" ];
 
   nativeBuildInputs = [ cmake wrapQtAppsHook ];
diff --git a/pkgs/development/libraries/zint/qobject.patch b/pkgs/development/libraries/zint/qobject.patch
new file mode 100644
index 000000000000..f991d52648f3
--- /dev/null
+++ b/pkgs/development/libraries/zint/qobject.patch
@@ -0,0 +1,12 @@
+diff --git a/backend_qt/qzint.h b/backend_qt/qzint.h
+index d57ab6a..62fb0a4 100644
+--- a/backend_qt/qzint.h
++++ b/backend_qt/qzint.h
+@@ -19,6 +19,7 @@
+ #ifndef QZINT_H
+ #define QZINT_H
+ 
++#include <QObject>
+ #include <QColor>
+ #include <QPainter>
+ #include "zint.h"
