From: "Zig Uana" <git@ziguana.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-compute-runtime: add a patch to fix typo
Date: Fri, 20 Jan 2023 16:22:04 +0000
Message-ID: <211792.patch.02811f22ae48@nixpkgs.nixlore.dev>
In-Reply-To: <211792@nixpkgs.nixlore.dev>
References: <211792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211792/commits/02811f22ae488f2faeb434b967f0234004e6d34d
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/intel-compute-runtime/default.nix   |  2 ++
 .../intel-compute-runtime/fix_typo.patch      | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/os-specific/linux/intel-compute-runtime/fix_typo.patch

diff --git a/pkgs/os-specific/linux/intel-compute-runtime/default.nix b/pkgs/os-specific/linux/intel-compute-runtime/default.nix
index d2d7c6218ae7..e50380d6d99d 100644
--- a/pkgs/os-specific/linux/intel-compute-runtime/default.nix
+++ b/pkgs/os-specific/linux/intel-compute-runtime/default.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-CWiWkv3CmHhXAk2M92voeQ06ximSOnT9hgIA4rIxWmM=";
   };
 
+  patches = [ ./fix_typo.patch ];
+
   nativeBuildInputs = [ cmake pkg-config ];
 
   buildInputs = [ intel-gmmlib intel-graphics-compiler libva level-zero ];
diff --git a/pkgs/os-specific/linux/intel-compute-runtime/fix_typo.patch b/pkgs/os-specific/linux/intel-compute-runtime/fix_typo.patch
new file mode 100644
index 000000000000..c21485bf997f
--- /dev/null
+++ b/pkgs/os-specific/linux/intel-compute-runtime/fix_typo.patch
@@ -0,0 +1,26 @@
+diff --git a/level_zero/core/source/fabric/fabric.cpp b/level_zero/core/source/fabric/fabric.cpp
+index 8d165eecc..269b239c1 100644
+--- a/level_zero/core/source/fabric/fabric.cpp
++++ b/level_zero/core/source/fabric/fabric.cpp
+@@ -56,7 +56,7 @@ FabricVertex *FabricVertex::createFromDevice(Device *device) {
+     memcpy_s(fabricVertex->properties.uuid.id, ZE_MAX_UUID_SIZE, deviceProperties.uuid.id, ZE_MAX_DEVICE_UUID_SIZE);
+ 
+     if (deviceProperties.flags & ZE_DEVICE_PROPERTY_FLAG_SUBDEVICE) {
+-        fabricVertex->properties.type = ZE_FABRIC_VERTEX_EXP_TYPE_SUBEVICE;
++        fabricVertex->properties.type = ZE_FABRIC_VERTEX_EXP_TYPE_SUBDEVICE;
+     } else {
+         fabricVertex->properties.type = ZE_FABRIC_VERTEX_EXP_TYPE_DEVICE;
+     }
+diff --git a/level_zero/core/test/unit_tests/sources/fabric/test_fabric.cpp b/level_zero/core/test/unit_tests/sources/fabric/test_fabric.cpp
+index 0d7fe2a53..a930ed1e3 100644
+--- a/level_zero/core/test/unit_tests/sources/fabric/test_fabric.cpp
++++ b/level_zero/core/test/unit_tests/sources/fabric/test_fabric.cpp
+@@ -110,7 +110,7 @@ TEST_F(FabricVertexFixture, givenFabricVerticesAreCreatedWhenzeFabricVertexGetPr
+                                const ze_pci_ext_properties_t &pciProperties) {
+         EXPECT_TRUE(0 == std::memcmp(vertexProperties.uuid.id, deviceProperties.uuid.id, sizeof(vertexProperties.uuid.id)));
+         if (deviceProperties.flags & ZE_DEVICE_PROPERTY_FLAG_SUBDEVICE) {
+-            EXPECT_EQ(vertexProperties.type, ZE_FABRIC_VERTEX_EXP_TYPE_SUBEVICE);
++            EXPECT_EQ(vertexProperties.type, ZE_FABRIC_VERTEX_EXP_TYPE_SUBDEVICE);
+         } else {
+             EXPECT_EQ(vertexProperties.type, ZE_FABRIC_VERTEX_EXP_TYPE_DEVICE);
+         }
