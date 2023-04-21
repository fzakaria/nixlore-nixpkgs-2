From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dockbarx: 1.0-beta -> 1.0-beta2
Date: Fri, 21 Apr 2023 00:53:25 +0000
Message-ID: <227372.patch.5d8ba448c27a@nixpkgs.nixlore.dev>
In-Reply-To: <227372@nixpkgs.nixlore.dev>
References: <227372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227372/commits/5d8ba448c27a7ac5e06cdc278240d6eddaad816d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xuzhen/dockbarx/compare/1.0-beta...1.0-beta2
---
 pkgs/applications/misc/dockbarx/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/dockbarx/default.nix b/pkgs/applications/misc/dockbarx/default.nix
index 9471751844e0..3b147bdcc360 100644
--- a/pkgs/applications/misc/dockbarx/default.nix
+++ b/pkgs/applications/misc/dockbarx/default.nix
@@ -11,25 +11,23 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "dockbarx";
-  version = "${ver}-${rev}";
-  ver = "1.0-beta";
-  rev = "d98020ec49f3e3a5692ab2adbb145bbe5a1e80fe";
+  version = "1.0-beta2";
 
   src = fetchFromGitHub {
     owner = "xuzhen";
     repo = "dockbarx";
-    rev = rev;
-    sha256 = "0xwqxh5mr2bi0sk54b848705awp0lfpd91am551811j2bdkbs04m";
+    rev = version;
+    sha256 = "sha256-WMRTtprDHUbOOYVHshx7WpBlYshbiDjI12Rw3tQQuPI=";
   };
 
   nativeBuildInputs = [
     glib.dev
+    gobject-introspection
     python3Packages.polib
     wrapGAppsHook
   ];
 
   buildInputs = [
-    gobject-introspection
     gtk3
     libwnck
     keybinder3
