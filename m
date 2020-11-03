From: "alfianguide" <alfianguide@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] introduce patch(.diff) to slstatus and dmenu
Date: Tue, 03 Nov 2020 00:21:42 +0000
Message-ID: <102559.patch.1995b9285315@nixpkgs.nixlore.dev>
In-Reply-To: <102559@nixpkgs.nixlore.dev>
References: <102559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102559/commits/1995b928531535aca7ff1cc9b527078e58d07ff7
X-GitHub-Login: ahdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12510a70e9d0..514c96393fa3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7165,6 +7165,7 @@ in
   slsnif = callPackage ../tools/misc/slsnif { };
 
   slstatus = callPackage ../applications/misc/slstatus {
+    patches = config.slstatus.patches or [];
     conf = config.slstatus.conf or null;
   };
 
@@ -20428,8 +20429,12 @@ in
   djview = libsForQt5.callPackage ../applications/graphics/djview { };
   djview4 = pkgs.djview;
 
-  dmenu = callPackage ../applications/misc/dmenu { };
-  dmenu-wayland = callPackage ../applications/misc/dmenu/wayland.nix { };
+  dmenu = callPackage ../applications/misc/dmenu {
+    patches = config.dmenu.patches or [];
+  };
+  dmenu-wayland = callPackage ../applications/misc/dmenu/wayland.nix {
+    patches = config.dmenu.patches or [];
+  };
 
   dmensamenu = callPackage ../applications/misc/dmensamenu {
     inherit (python3Packages) buildPythonApplication requests;
