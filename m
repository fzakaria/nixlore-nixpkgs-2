From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mcpelauncher-ui-qt: init at 0.9.0
Date: Tue, 16 May 2023 15:47:08 +0000
Message-ID: <232256.patch.25b55187a661@nixpkgs.nixlore.dev>
In-Reply-To: <232256@nixpkgs.nixlore.dev>
References: <232256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232256/commits/25b55187a661373b9b2e81c4bdf580041c65798b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mcpelauncher/ui.nix  | 53 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/games/mcpelauncher/ui.nix

diff --git a/pkgs/games/mcpelauncher/ui.nix b/pkgs/games/mcpelauncher/ui.nix
new file mode 100644
index 000000000000..d4c037789421
--- /dev/null
+++ b/pkgs/games/mcpelauncher/ui.nix
@@ -0,0 +1,53 @@
+{ lib
+, callPackage
+, stdenv
+, fetchFromGitHub
+, cmake
+, wrapQtAppsHook
+, zlib
+, libzip
+, curl
+, protobuf
+, qt5
+, withPlayLicenseCheck ? true
+}:
+
+let
+  common = callPackage ./common.nix { };
+in
+stdenv.mkDerivation rec {
+  pname = "mcpelauncher-ui-qt";
+  version = common.version;
+
+  src = fetchFromGitHub {
+    owner = common.owner;
+    repo = "mcpelauncher-ui-manifest";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-qVMHH/joeCf3hV7KGZ2TxzzKSG+t46ZViYoCe9XVjzI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    zlib
+    libzip
+    curl
+    protobuf
+    qt5.qtwebengine
+    qt5.qtquickcontrols2
+  ];
+
+  cmakeFlags = lib.optionals (!withPlayLicenseCheck) [
+    "-DLAUNCHER_ENABLE_GOOGLE_PLAY_LICENCE_CHECK=OFF"
+  ];
+
+  meta = with lib; {
+    inherit (common) homepage maintainers platforms;
+    description = "${common.description} - Qt UI";
+    license = licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab527c5ac7f6..70efc6ad5f28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36529,6 +36529,8 @@ with pkgs;
 
   mars = callPackage ../games/mars { };
 
+  mcpelauncher-ui-qt = libsForQt5.callPackage ../games/mcpelauncher/ui.nix { };
+
   megaglest = callPackage ../games/megaglest { };
 
   methane = callPackage ../games/methane { };
