From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] vulkanPackages_latest: init
Date: Thu, 04 May 2023 12:54:01 +0000
Message-ID: <229897.patch.651f586c5ac8@nixpkgs.nixlore.dev>
In-Reply-To: <229897@nixpkgs.nixlore.dev>
References: <229897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229897/commits/651f586c5ac850f154b8021ed217d8fd30f9a12f
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/vulkan/versions-latest.nix | 29 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  5 ++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/vulkan/versions-latest.nix

diff --git a/pkgs/development/vulkan/versions-latest.nix b/pkgs/development/vulkan/versions-latest.nix
new file mode 100644
index 000000000000..9fc80e76828a
--- /dev/null
+++ b/pkgs/development/vulkan/versions-latest.nix
@@ -0,0 +1,29 @@
+# When upgrading vulkanPackages_sdk, remember to upgrade MoltenVK as well.
+rec {
+  gfxreconstructVersion = "0.9.19";
+  gfxreconstructRev = "v${gfxreconstructVersion}";
+  gfxreconstructHash = "sha256-a1eMfVhBpnNoh0JTElHsPBfITlxeCbQKbDCGbj1ub1o=";
+
+  glslangVersion = "12.1.0";
+  glslangRev = glslangVersion;
+  glslangHash = "sha256-U45/7G02o82EP4zh7i2Go0VCnsO1B7vxDwIokjyo5Rk=";
+
+  # Same version as SDK
+  spirvVersion = "1.3.243.0";
+  spirvRev = "sdk-${spirvVersion}";
+  spirvCrossHash = "sha256-snxbTI4q0YQq8T5NQD3kcsN59iJnhlLiu1Fvr+fCDeQ=";
+  spirvHeadersHash = "sha256-VOq3r6ZcbDGGxjqC4IoPMGC5n1APUPUAs9xcRzxdyfk=";
+  spirvToolsHash = "sha256-l44Ru0WjROQEDNU/2YQJGti1uDZP9osRdfsXus5EGX0=";
+
+  vulkanVersion = "1.3.249";
+  vulkanRev = "v${vulkanVersion}";
+  vulkanHeadersHash = "sha256-PLqF9lO7vWvgRZvXLmOcNhTgkB+3TXUa0eoALwDc5Ws=";
+  vulkanLoaderHash = "sha256-v4GEZEcQP3+oiT66sgysIZ2PdLSidyYjecb3TmcHG2Y=";
+
+  vulkanToolsVersion = "1.3.249";
+  vulkanToolsRev = "v${vulkanToolsVersion}";
+  vulkanExtensionLayerHash = "sha256-a1eMfVhBpnNoh0JTElHsPBfITlxeCbQKbDCGbj1ub1o=";
+  vulkanToolsHash = "sha256-+d0Yp+e/wzlRmUIs4SffiphkqmM/7avJrt3JNOgO19I=";
+  vulkanToolsLunarGHash = "sha256-yQE6tjUxIZEMspxDaO9AoSjoEHQl2eDAc0E/aVQZnxQ=";
+  vulkanValidationLayerHash = "sha256-+Vjy3hzzpC+bFNSEHLsfUaaHMSrMv2G+B8lGjui0fJs=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b288b624f4a..9fe2fbbf01f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24249,6 +24249,11 @@ with pkgs;
     spirv-tools vulkan-extension-layer vulkan-headers vulkan-loader vulkan-tools
     vulkan-tools-lunarg vulkan-validation-layers;
 
+  vulkanPackages_latest = recurseIntoAttrs (import ../development/vulkan {
+    inherit lib pkgs;
+    vulkanVersions = import ../development/vulkan/versions-latest.nix;
+  });
+
   vxl = callPackage ../development/libraries/vxl { };
 
   waffle = callPackage ../development/libraries/waffle { };
