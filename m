From: "Cleeyv" <cleeyv@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitmask-vpn: 0.21.6 -> 0.21.11
Date: Fri, 01 Sep 2023 19:05:42 +0000
Message-ID: <252831.patch.3042545ab400@nixpkgs.nixlore.dev>
In-Reply-To: <252831@nixpkgs.nixlore.dev>
References: <252831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252831/commits/3042545ab400f4feb1452e7f6e3d22577c906c9d
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/bitmask-vpn/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
index 7d0c09107d6e8..c3e8538acb8dc 100644
--- a/pkgs/tools/networking/bitmask-vpn/default.nix
+++ b/pkgs/tools/networking/bitmask-vpn/default.nix
@@ -16,6 +16,7 @@
 , qmltermwidget
 , qtbase
 , qtdeclarative
+, qtgraphicaleffects
 , qtinstaller
 , qtquickcontrols
 , qtquickcontrols2
@@ -25,14 +26,14 @@
 , provider ? "riseup"
 }:
 let
-  version = "0.21.6";
+  version = "0.21.11";
 
   src = fetchFromGitLab {
     domain = "0xacab.org";
     owner = "leap";
     repo = "bitmask-vpn";
     rev = version;
-    sha256 = "sha256-LMz+ZgQVFGujoLA8rlyZ3VnW/NSlPipD5KwCe+cFtnY=";
+    sha256 = "sha256-mhmKG6Exxh64oeeeLezJYWEw61iIHLasHjLomd2L8P4=";
   };
 
   # bitmask-root is only used on GNU/Linux
@@ -98,7 +99,6 @@ buildGoModule rec {
     pkg-config
     python3Packages.wrapPython
     qmake
-    qtquickcontrols
     qtquickcontrols2
     qttools
     which
@@ -109,6 +109,9 @@ buildGoModule rec {
     qtbase
     qmltermwidget
     qtdeclarative
+    qtgraphicaleffects
+    qtquickcontrols
+    qtquickcontrols2
   ] ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security ];
   # FIXME: building on Darwin currently fails
   # due to missing debug symbols for Qt,
