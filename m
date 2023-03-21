From: "Sorin Iclanzan" <sorin@iclanzan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authenticator: fix aarch64 build
Date: Tue, 21 Mar 2023 22:37:02 +0000
Message-ID: <222432.patch.817030a8ca60@nixpkgs.nixlore.dev>
In-Reply-To: <222432@nixpkgs.nixlore.dev>
References: <222432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222432/commits/817030a8ca6016e7915207c14b683c2bfebc9ac1
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/authenticator/default.nix | 3 ---
 pkgs/top-level/all-packages.nix                  | 6 +++---
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/authenticator/default.nix b/pkgs/applications/misc/authenticator/default.nix
index 5f6d1c419567..e7cd34bbb06d 100644
--- a/pkgs/applications/misc/authenticator/default.nix
+++ b/pkgs/applications/misc/authenticator/default.nix
@@ -78,8 +78,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ austinbutler ];
     platforms = lib.platforms.linux;
-    # Fails to build on aarch64 with error
-    # "a label can only be part of a statement and a declaration is not a statement"
-    broken = stdenv.isLinux && stdenv.isAarch64;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7646153293e..769d4d8f05fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2814,13 +2814,13 @@ with pkgs;
   audiowaveform = callPackage ../tools/audio/audiowaveform { };
 
   authenticator = callPackage ../applications/misc/authenticator rec {
-    # Remove when GTK is upgraded past 4.8
+    # Remove when GTK is upgraded to at least the version below
     # https://github.com/NixOS/nixpkgs/issues/216770
     gtk4 = pkgs.gtk4.overrideAttrs (_: rec {
-      version = "4.9.4";
+      version = "4.10.0";
       src = fetchurl {
         url = "mirror://gnome/sources/gtk/${lib.versions.majorMinor version}/gtk-${version}.tar.xz";
-        sha256 = "sha256-kaOv1YQB1OXYHjCwjuPxE6R2j/EBQDNqcqMmx3JyvjA=";
+        sha256 = "sha256-jcHnw7OkZ3Lw+kFqjKP9IdDQs7A/swfS5zJ+vuaWJuQ=";
       };
     });
     wrapGAppsHook4 = wrapGAppsHook.override { gtk3 = gtk4; };
