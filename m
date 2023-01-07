From: "Nicholas Sielicki" <git@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stumpwm: version bump via lisp-modules-new
Date: Sat, 07 Jan 2023 02:44:52 +0000
Message-ID: <209405.patch.099fab0145fe@nixpkgs.nixlore.dev>
In-Reply-To: <209405@nixpkgs.nixlore.dev>
References: <209405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209405/commits/099fab0145fed5b0d4f55f4ca7dd118d44b158d0
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/stumpwm.nix | 4 ++--
 pkgs/top-level/all-packages.nix                        | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/stumpwm.nix b/nixos/modules/services/x11/window-managers/stumpwm.nix
index 162af689dbba..48fd5be09db8 100644
--- a/nixos/modules/services/x11/window-managers/stumpwm.nix
+++ b/nixos/modules/services/x11/window-managers/stumpwm.nix
@@ -15,10 +15,10 @@ in
     services.xserver.windowManager.session = singleton {
       name = "stumpwm";
       start = ''
-        ${pkgs.lispPackages.stumpwm}/bin/stumpwm &
+        ${pkgs.stumpwm}/bin/stumpwm &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.lispPackages.stumpwm ];
+    environment.systemPackages = [ pkgs.stumpwm ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0360d1807be..6abb9a0082ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32476,7 +32476,7 @@ with pkgs;
 
   stumpish = callPackage ../applications/window-managers/stumpish {};
 
-  stumpwm = lispPackages.stumpwm;
+  stumpwm = lispPackages_new.sbclPackages.stumpwm;
 
   sublime = callPackage ../applications/editors/sublime/2 { };
 
