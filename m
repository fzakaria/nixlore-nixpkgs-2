From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mlterm: cleanup `Cocoa` unused input
Date: Sat, 15 Apr 2023 00:12:38 +0000
Message-ID: <226218.patch.a4f65246a09e@nixpkgs.nixlore.dev>
In-Reply-To: <226218@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218/commits/a4f65246a09e08246d1eee2c1fad7f537cfb4bd0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/mlterm/default.nix | 1 -
 pkgs/top-level/all-packages.nix                         | 4 +---
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index 66148adde2d2..bc93f167e85d 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -5,7 +5,6 @@
 , libssh2 #build-in ssh
 , fcitx5, fcitx5-gtk, ibus, uim #IME
 , wrapGAppsHook #color picker in mlconfig
-, Cocoa #Darwin
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cba86cf44d7f..b89a588ea051 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2571,9 +2571,7 @@ with pkgs;
 
   microcom = callPackage ../applications/terminal-emulators/microcom { };
 
-  mlterm = darwin.apple_sdk_11_0.callPackage ../applications/terminal-emulators/mlterm {
-    inherit (darwin.apple_sdk_11_0.frameworks) Cocoa;
-  };
+  mlterm = darwin.apple_sdk_11_0.callPackage ../applications/terminal-emulators/mlterm { };
 
   mrxvt = callPackage ../applications/terminal-emulators/mrxvt { };
 
