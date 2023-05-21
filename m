From: "Stijn DW" <nixdev@rinsa.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroshare: fix build failure
Date: Sun, 21 May 2023 19:04:23 +0000
Message-ID: <233283.patch.3cd4c7cc769d@nixpkgs.nixlore.dev>
In-Reply-To: <233283@nixpkgs.nixlore.dev>
References: <233283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233283/commits/3cd4c7cc769d71eb2989e8e4901c752b85733b34
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0781ee46f9463b1be668a3864c54d465e5e05331)
---
 .../networking/p2p/retroshare/cpp-filesystem.patch   | 12 ++++++++++++
 .../networking/p2p/retroshare/default.nix            |  1 +
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/applications/networking/p2p/retroshare/cpp-filesystem.patch

diff --git a/pkgs/applications/networking/p2p/retroshare/cpp-filesystem.patch b/pkgs/applications/networking/p2p/retroshare/cpp-filesystem.patch
new file mode 100644
index 000000000000..e9aa64e2871a
--- /dev/null
+++ b/pkgs/applications/networking/p2p/retroshare/cpp-filesystem.patch
@@ -0,0 +1,12 @@
+diff --git a/libretroshare/src/util/rsdir.cc b/libretroshare/src/util/rsdir.cc
+index 8556b8198..d63699216 100644
+--- a/libretroshare/src/util/rsdir.cc
++++ b/libretroshare/src/util/rsdir.cc
+@@ -47,6 +47,7 @@
+ 
+ #include <fstream>
+ #include <stdexcept>
++#include <filesystem>
+ 
+ #if defined(WIN32) || defined(__CYGWIN__)
+ #include "util/rsstring.h"
diff --git a/pkgs/applications/networking/p2p/retroshare/default.nix b/pkgs/applications/networking/p2p/retroshare/default.nix
index 7a213b880348..680905e42bca 100644
--- a/pkgs/applications/networking/p2p/retroshare/default.nix
+++ b/pkgs/applications/networking/p2p/retroshare/default.nix
@@ -19,6 +19,7 @@ mkDerivation rec {
     # The build normally tries to get git sub-modules during build
     # but we already have them checked out
     ./no-submodules.patch
+    ./cpp-filesystem.patch
   ];
 
   nativeBuildInputs = [ pkg-config qmake cmake ];
