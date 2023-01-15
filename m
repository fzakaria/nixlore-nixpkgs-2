From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.qt3d: override src to include submodules
Date: Sun, 15 Jan 2023 02:37:03 +0000
Message-ID: <210809.patch.c140730d40d7@nixpkgs.nixlore.dev>
In-Reply-To: <210809@nixpkgs.nixlore.dev>
References: <210809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210809/commits/c140730d40d723c3c74a8d24bceef363495a3aef
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.15/srcs.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/5.15/srcs.nix b/pkgs/development/libraries/qt-5/5.15/srcs.nix
index 36cab60e97b4..4bc04dbefd01 100644
--- a/pkgs/development/libraries/qt-5/5.15/srcs.nix
+++ b/pkgs/development/libraries/qt-5/5.15/srcs.nix
@@ -22,6 +22,19 @@ let
 in
 lib.mapAttrs mk (lib.importJSON ./srcs-generated.json)
 // {
+  qt3d = {
+    inherit version;
+    src = fetchgit {
+      url = "https://invent.kde.org/qt/qt/qt3d.git";
+      rev = "c3c7e6ebc29cce466d954f72f340a257d76b5ec2";
+      sha256 = "sha256-KMWZ4N2OO7TBVpcgvQf/gweZRT62i9XABOnq0x94PY4=";
+      fetchLFS = false;
+      fetchSubmodules = true;
+      deepClone = false;
+      leaveDotGit = false;
+    };
+  };
+
   # qtwebkit does not have an official release tarball on the qt mirror and is
   # mostly maintained by the community.
   qtwebkit = rec {
