From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] caesium-image-compressor: init at 2.6.0
Date: Thu, 18 May 2023 00:26:09 +0000
Message-ID: <232527.patch.56d1cb2a7858@nixpkgs.nixlore.dev>
In-Reply-To: <232527@nixpkgs.nixlore.dev>
References: <232527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232527/commits/56d1cb2a785850db761444aaba18590570f582f8
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../caesium-image-compressor/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/applications/graphics/caesium-image-compressor/default.nix

diff --git a/pkgs/applications/graphics/caesium-image-compressor/default.nix b/pkgs/applications/graphics/caesium-image-compressor/default.nix
new file mode 100644
index 000000000000..8660dadafb8e
--- /dev/null
+++ b/pkgs/applications/graphics/caesium-image-compressor/default.nix
@@ -0,0 +1,53 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, fetchpatch
+, wrapQtAppsHook
+, cmake
+, qtbase
+, qtsvg
+, qttools
+, libcaesium
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "caesium-image-compressor";
+  version = "2.6.0";
+
+  src = fetchFromGitHub {
+    owner = "Lymphatus";
+    repo = "caesium-image-compressor";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-TbhcGGS22wfN47R78Ns2Nct8w7haMCNDatG8NXRXeK4=";
+  };
+
+  patches = [
+    # Fix finding libcaesium
+    # https://github.com/Lymphatus/caesium-image-compressor/pull/206
+    (fetchpatch {
+      url = "https://github.com/Lymphatus/caesium-image-compressor/commit/4293296340e0bd497d26d9420d00f39c30b0e9e6.patch";
+      hash = "sha256-vJl/JznSm8oUYcOIFMf6/+1R1s39C8TPjuX0q92SDcU=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libcaesium
+    qtbase
+    qtsvg
+    qttools
+  ];
+
+  meta = with lib; {
+    description = "Reduce file size while preserving the overall quality of the image";
+    homepage = "https://github.com/Lymphatus/caesium-image-compressor";
+    mainProgram = "caesium-image-compressor";
+    platforms = platforms.linux;
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4068bae4a26d..b367e7d5032c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30614,6 +30614,8 @@ with pkgs;
 
   caerbannog = callPackage ../applications/misc/caerbannog { };
 
+  caesium-image-compressor = qt6Packages.callPackage ../applications/graphics/caesium-image-compressor { };
+
   cardo = callPackage ../data/fonts/cardo { };
 
   cage = callPackage ../applications/window-managers/cage {
