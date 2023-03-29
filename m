From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cinnamon.xapp: 2.4.2 -> 2.4.3
Date: Wed, 29 Mar 2023 03:34:09 +0000
Message-ID: <223679.patch.4831d420c2a7@nixpkgs.nixlore.dev>
In-Reply-To: <223679@nixpkgs.nixlore.dev>
References: <223679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223679/commits/4831d420c2a71b2e28088be404540adf658ba263
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/xapp/compare/2.4.2...2.4.3
---
 pkgs/desktops/cinnamon/xapp/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/desktops/cinnamon/xapp/default.nix b/pkgs/desktops/cinnamon/xapp/default.nix
index 1c4330221a66..719a8dd3968a 100644
--- a/pkgs/desktops/cinnamon/xapp/default.nix
+++ b/pkgs/desktops/cinnamon/xapp/default.nix
@@ -1,5 +1,4 @@
 { fetchFromGitHub
-, fetchpatch
 , glib
 , gobject-introspection
 , gtk3
@@ -23,7 +22,7 @@
 
 stdenv.mkDerivation rec {
   pname = "xapp";
-  version = "2.4.2";
+  version = "2.4.3";
 
   outputs = [ "out" "dev" ];
 
@@ -31,18 +30,9 @@ stdenv.mkDerivation rec {
     owner = "linuxmint";
     repo = pname;
     rev = version;
-    hash = "sha256-etB+q7FIwbApTUk8RohAy3kHX8Vb4cSY/qkvhj94yTM=";
+    hash = "sha256-j04vy/uVWY08Xdxqfo2MMUAlqsUMJTsAt67+XjkdhFg=";
   };
 
-  patches = [
-    # xapp-sn-watcher crashes on cinnamon with glib 2.76.0
-    # https://github.com/linuxmint/xapp/issues/165
-    (fetchpatch {
-      url = "https://github.com/linuxmint/xapp/commit/3ef9861d6228c2061fbde2c0554be5ae6f42befa.patch";
-      sha256 = "sha256-7hYXA43UQpBLLjRVPoACc8xdhKyKnt3cDUBL4PhEtJY=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     ninja
