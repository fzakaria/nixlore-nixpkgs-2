From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpm-cmake: use github source
Date: Mon, 12 Dec 2022 18:47:02 +0000
Message-ID: <205817.patch.0348abd7fc53@nixpkgs.nixlore.dev>
In-Reply-To: <205817@nixpkgs.nixlore.dev>
References: <205817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205817/commits/0348abd7fc538b3c6be4889c68a102d889416a8a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, include README and CONTRIBUTING docs.
---
 pkgs/development/tools/cpm-cmake/default.nix | 43 ++++++++++++++++++++
 pkgs/development/tools/cpm/default.nix       | 40 ------------------
 pkgs/top-level/all-packages.nix              |  2 +-
 3 files changed, 44 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/development/tools/cpm-cmake/default.nix
 delete mode 100644 pkgs/development/tools/cpm/default.nix

diff --git a/pkgs/development/tools/cpm-cmake/default.nix b/pkgs/development/tools/cpm-cmake/default.nix
new file mode 100644
index 000000000000..9689df362aa8
--- /dev/null
+++ b/pkgs/development/tools/cpm-cmake/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cpm-cmake";
+  version = "0.36.0";
+
+  src = fetchFromGitHub {
+    owner = "cpm-cmake";
+    repo = "cpm.cmake";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-XI3yDBhmglQnIe/t6sfL9WxaclqtOgE1kDmocQL+xnA=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/{,doc/}cpm
+    install -Dm644 cmake/CPM.cmake $out/share/cpm/CPM.cmake
+    install -Dm644 README.md CONTRIBUTING.md $out/share/doc/cpm/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/cpm-cmake/CPM.cmake";
+    description = "CMake's missing package manager";
+    longDescription = ''
+      CPM.cmake is a cross-platform CMake script that adds dependency
+      management capabilities to CMake. It's built as a thin wrapper around
+      CMake's FetchContent module that adds version control, caching, a
+      simple API and more.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ ken-matsui ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/development/tools/cpm/default.nix b/pkgs/development/tools/cpm/default.nix
deleted file mode 100644
index 1d5bdc3b694f..000000000000
--- a/pkgs/development/tools/cpm/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchurl
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "cpm";
-  version = "0.36.0";
-
-  src = fetchurl {
-    url = "https://github.com/cpm-cmake/CPM.cmake/releases/download/v${version}/CPM.cmake";
-    sha256 = "sha256-F5YA1Z8OdSihipjo7QhqIZMKBcvm9WyfJ5l4WZwW9Cc=";
-  };
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 $src $out/share/cpm/CPM.cmake
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/cpm-cmake/CPM.cmake";
-    description = "CMake's missing package manager";
-    longDescription = ''
-      CPM.cmake is a cross-platform CMake script that adds dependency
-      management capabilities to CMake. It's built as a thin wrapper around
-      CMake's FetchContent module that adds version control, caching, a
-      simple API and more.
-    '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ ken-matsui ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7383aeceae9e..6a08bc00a752 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -434,7 +434,7 @@ with pkgs;
 
   cp437 = callPackage ../tools/misc/cp437 { };
 
-  cpm = callPackage ../development/tools/cpm { };
+  cpm-cmake = callPackage ../development/tools/cpm-cmake { };
 
   cpu-x = callPackage ../applications/misc/cpu-x { };
 
