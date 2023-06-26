From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] [wip] tde.tde-cmake: init
Date: Mon, 26 Jun 2023 15:11:23 +0000
Message-ID: <239953.patch.5f5c2b02681a@nixpkgs.nixlore.dev>
In-Reply-To: <239953@nixpkgs.nixlore.dev>
References: <239953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239953/commits/5f5c2b02681af372ceb905163de46f25bc72befc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/tde/default.nix             |  1 +
 pkgs/desktops/tde/tde-cmake/default.nix   | 24 +++++++++++++++++++++++
 pkgs/desktops/tde/tde-cmake/setup-hook.sh |  4 ++++
 3 files changed, 29 insertions(+)
 create mode 100644 pkgs/desktops/tde/tde-cmake/default.nix
 create mode 100644 pkgs/desktops/tde/tde-cmake/setup-hook.sh

diff --git a/pkgs/desktops/tde/default.nix b/pkgs/desktops/tde/default.nix
index d3d8c67fda2d..ac95e5e2a6c6 100644
--- a/pkgs/desktops/tde/default.nix
+++ b/pkgs/desktops/tde/default.nix
@@ -19,6 +19,7 @@ in {
 
   # Components
 
+  tde-cmake = callPackage ./tde-cmake { };
   tqt3 = callPackage ./tqt3 { };
 
 })
diff --git a/pkgs/desktops/tde/tde-cmake/default.nix b/pkgs/desktops/tde/tde-cmake/default.nix
new file mode 100644
index 000000000000..a67f32c7cc19
--- /dev/null
+++ b/pkgs/desktops/tde/tde-cmake/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, stdenvNoCC
+, tde
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit (tde.mkTDEComponent tde.sources.tde-cmake)
+    pname version src;
+
+  # CMakeLists.txt tries to install things at CMAKE_ROOT. It is better to ignore
+  # it and use a setupHook.
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -pv $out/lib/cmake
+    cp -R modules templates $out/lib/cmake/
+
+    runHook postInstall
+  '';
+
+  setupHook = ./setup-hook.sh;
+
+  inherit (tde.mkTDEComponent tde.sources.tde-cmake) meta;
+})
diff --git a/pkgs/desktops/tde/tde-cmake/setup-hook.sh b/pkgs/desktops/tde/tde-cmake/setup-hook.sh
new file mode 100644
index 000000000000..519f069ba034
--- /dev/null
+++ b/pkgs/desktops/tde/tde-cmake/setup-hook.sh
@@ -0,0 +1,4 @@
+tdeCmakeEnvHook() {
+  cmakeFlagsArray+=("-DCMAKE_MODULE_PATH=@out@/lib/cmake/modules;@out@/lib/cmake/templates")
+}
+addEnvHooks "$targetOffset" tdeCmakeEnvHook
