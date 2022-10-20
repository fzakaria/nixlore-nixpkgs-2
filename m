From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauray: init at 1.0.1
Date: Thu, 20 Oct 2022 01:50:46 +0000
Message-ID: <196855.patch.2e9c023d0b56@nixpkgs.nixlore.dev>
In-Reply-To: <196855@nixpkgs.nixlore.dev>
References: <196855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196855/commits/2e9c023d0b567ce779a212cb4290cb8395946cf1
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/tauray/default.nix | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/applications/graphics/tauray/default.nix

diff --git a/pkgs/applications/graphics/tauray/default.nix b/pkgs/applications/graphics/tauray/default.nix
new file mode 100644
index 000000000000..fd21fb8c440e
--- /dev/null
+++ b/pkgs/applications/graphics/tauray/default.nix
@@ -0,0 +1,65 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, graphviz
+, doxygen
+, pkg-config
+, python3
+, libcbor
+, czmq
+, glm
+, nng
+, mbedtls
+, openxr-loader
+, SDL2
+, shaderc
+, spirv-headers
+, vulkan-headers
+, vulkan-loader
+, wayland
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tauray";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "vga-group";
+    repo = "tauray";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-Q3Dv96iptDvmBp9mIVSYzb7EnIzD1kFejwrFuc1HqdU=";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [
+    czmq
+    glm
+    libcbor
+    nng
+    mbedtls
+    openxr-loader
+    (SDL2.override { withStatic = true; })
+    vulkan-loader
+    wayland
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    graphviz
+    doxygen
+    pkg-config
+    python3
+    shaderc
+    vulkan-headers
+  ];
+
+  meta = with lib; {
+    description = "A real-time rendering framework, with a focus on distributed computing, scalability, portability and low latency";
+    homepage = "https://github.com/vga-group/tauray";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ jansol ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+})
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e21d9b8cdd8..5edfa9b17bf5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1405,6 +1405,8 @@ with pkgs;
 
   tauon = callPackage ../applications/audio/tauon { };
 
+  tauray = callPackage ../applications/graphics/tauray { };
+
   tere = callPackage ../tools/misc/tere { };
 
   termusic = callPackage ../applications/audio/termusic { };
