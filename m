From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tuigreet: move from os-specific/linux to applications/display-managers/greetd
Date: Fri, 14 Oct 2022 04:04:15 +0000
Message-ID: <195904.patch.7dff124c52ea@nixpkgs.nixlore.dev>
In-Reply-To: <195904@nixpkgs.nixlore.dev>
References: <195904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195904/commits/7dff124c52eaa58b2da3b7e92a69de584319c177
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/greetd/tuigreet.nix      | 26 +++++++++++++++++++
 pkgs/os-specific/linux/tuigreet/default.nix   | 26 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 27 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/applications/display-managers/greetd/tuigreet.nix
 delete mode 100644 pkgs/os-specific/linux/tuigreet/default.nix

diff --git a/pkgs/applications/display-managers/greetd/tuigreet.nix b/pkgs/applications/display-managers/greetd/tuigreet.nix
new file mode 100644
index 000000000000..8660c4a1a49c
--- /dev/null
+++ b/pkgs/applications/display-managers/greetd/tuigreet.nix
@@ -0,0 +1,26 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tuigreet";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "apognu";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-8/2I6bk29/GqZ1ACuN9RgBiGAy7yt0iw2fagHfu4/BI=";
+  };
+
+  cargoSha256 = "sha256-fOs9a0/1c8Kh4JA5up3XSQ+km/FwSYzl0w4UDL4yU4M=";
+
+  meta = with lib; {
+    description = "Graphical console greeter for greetd";
+    homepage = "https://github.com/apognu/tuigreet";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ luc65r ivar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/tuigreet/default.nix b/pkgs/os-specific/linux/tuigreet/default.nix
deleted file mode 100644
index 8660c4a1a49c..000000000000
--- a/pkgs/os-specific/linux/tuigreet/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "tuigreet";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "apognu";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-8/2I6bk29/GqZ1ACuN9RgBiGAy7yt0iw2fagHfu4/BI=";
-  };
-
-  cargoSha256 = "sha256-fOs9a0/1c8Kh4JA5up3XSQ+km/FwSYzl0w4UDL4yU4M=";
-
-  meta = with lib; {
-    description = "Graphical console greeter for greetd";
-    homepage = "https://github.com/apognu/tuigreet";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ luc65r ivar ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2bc68df788b3..3745a89ac3ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28167,10 +28167,10 @@ with pkgs;
 
   greetd = recurseIntoAttrs {
     wlgreet = callPackage ../os-specific/linux/wlgreet { };
-    tuigreet = callPackage ../os-specific/linux/tuigreet { };
     dlm = callPackage ../applications/display-managers/greetd/dlm.nix { };
     greetd = callPackage ../applications/display-managers/greetd { };
     gtkgreet = callPackage ../applications/display-managers/greetd/gtkgreet.nix { };
+    tuigreet = callPackage ../applications/display-managers/greetd/tuigreet.nix { };
   };
 
   goldendict = libsForQt5.callPackage ../applications/misc/goldendict {
