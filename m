From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] shfm: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:18:04 +0000
Message-ID: <179279.patch.d2c526c2e6a8@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/d2c526c2e6a866f62245f54e9522893d62ed9966
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/shfm/default.nix            | 38 +++++++++++++++++++
 pkgs/applications/misc/shfm/default.nix       | 38 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 39 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/applications/file-managers/shfm/default.nix
 delete mode 100644 pkgs/applications/misc/shfm/default.nix

diff --git a/pkgs/applications/file-managers/shfm/default.nix b/pkgs/applications/file-managers/shfm/default.nix
new file mode 100644
index 000000000000..602151075fc7
--- /dev/null
+++ b/pkgs/applications/file-managers/shfm/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "shfm";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "dylanaraps";
+    repo = pname;
+    rev = version;
+    hash = "sha256-ilVrUFfyzOZgjbBTqlHA9hLaTHw1xHFo1Y/tjXygNEs=";
+  };
+
+  postPatch = ''
+    patchShebangs ./shfm
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -D shfm --target-directory $out/bin/
+    install -D README --target-directory $out/share/doc/${pname}/
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/dylanaraps/shfm";
+    description = "POSIX-shell based file manager";
+    license = licenses.mit;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/applications/misc/shfm/default.nix b/pkgs/applications/misc/shfm/default.nix
deleted file mode 100644
index 602151075fc7..000000000000
--- a/pkgs/applications/misc/shfm/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-}:
-
-stdenv.mkDerivation rec {
-  pname = "shfm";
-  version = "0.4.2";
-
-  src = fetchFromGitHub {
-    owner = "dylanaraps";
-    repo = pname;
-    rev = version;
-    hash = "sha256-ilVrUFfyzOZgjbBTqlHA9hLaTHw1xHFo1Y/tjXygNEs=";
-  };
-
-  postPatch = ''
-    patchShebangs ./shfm
-  '';
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -D shfm --target-directory $out/bin/
-    install -D README --target-directory $out/share/doc/${pname}/
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/dylanaraps/shfm";
-    description = "POSIX-shell based file manager";
-    license = licenses.mit;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c2053ec1cc0..8e0e78c446a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8904,7 +8904,7 @@ with pkgs;
 
   sfm = callPackage ../applications/file-managers/sfm { };
 
-  shfm = callPackage ../applications/misc/shfm { };
+  shfm = callPackage ../applications/file-managers/shfm { };
 
   noise-repellent = callPackage ../applications/audio/noise-repellent { };
 
