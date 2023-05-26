From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [wip] vgc: init at unstable-2023-06-02
Date: Fri, 26 May 2023 01:32:47 +0000
Message-ID: <234109.patch.7c97676fb53e@nixpkgs.nixlore.dev>
In-Reply-To: <234109@nixpkgs.nixlore.dev>
References: <234109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234109/commits/7c97676fb53e79b5867e96b1e34d7072cb78c9c8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/vgc/default.nix | 59 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/applications/graphics/vgc/default.nix

diff --git a/pkgs/applications/graphics/vgc/default.nix b/pkgs/applications/graphics/vgc/default.nix
new file mode 100644
index 000000000000..ab4b0d9b2204
--- /dev/null
+++ b/pkgs/applications/graphics/vgc/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, freetype
+, git
+, harfbuzz
+, libGLU
+, pkg-config
+, python3
+, wrapQtAppsHook
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vgc";
+  version = "unstable-2023-06-02";
+
+  src = fetchFromGitHub {
+    owner = "vgc";
+    repo = "vgc";
+    rev = "d761433d0a731e6bdc51247c4786e206560411f4";
+    hash = "sha256-KqvbmjqxiIlwRgXQxmQiBhbLoWuug8rRTwwWboGPCdU=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    git
+    pkg-config
+    python3
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    freetype
+    harfbuzz
+    libGLU
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+
+    pushd Release
+    mv bin lib $out
+    popd
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.vgc.io/";
+    description = "Next-Gen Graphic Design and 2D Animation";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0340f19c07ca..0873f6b374a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33367,6 +33367,8 @@ with pkgs;
 
   opentimestamps-client = python3Packages.callPackage ../tools/misc/opentimestamps-client { };
 
+  vgc = qt5.callPackage ../applications/graphics/vgc { };
+
   opentoonz = let
     opentoonz-libtiff = callPackage ../applications/graphics/opentoonz/libtiff.nix { };
   in qt5.callPackage ../applications/graphics/opentoonz {
