From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] vulkanPackages_latest.spirv-headers: 1.3.243.0 -> unstable-2023-04-27
Date: Thu, 04 May 2023 12:54:02 +0000
Message-ID: <229897.patch.b5561f021ce4@nixpkgs.nixlore.dev>
In-Reply-To: <229897@nixpkgs.nixlore.dev>
References: <229897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229897/commits/b5561f021ce41aa2e694043bb1f815b065c0dd0f
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/vulkan/spirv-headers/default.nix | 8 +++++---
 pkgs/development/vulkan/versions-latest.nix       | 7 ++++++-
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/vulkan/spirv-headers/default.nix b/pkgs/development/vulkan/spirv-headers/default.nix
index bb41719bac33..95178db81bf6 100644
--- a/pkgs/development/vulkan/spirv-headers/default.nix
+++ b/pkgs/development/vulkan/spirv-headers/default.nix
@@ -7,19 +7,21 @@
 
 stdenv.mkDerivation rec {
   pname = "spirv-headers";
-  version = vulkanVersions.spirvVersion or vulkanVersions.sdkVersion;
+  version = vulkanVersions.spirvHeadersVersion or
+    vulkanVersions.spirvVersion or vulkanVersions.sdkVersion;
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
-    rev = vulkanVersions.spirvRev or vulkanVersions.sdkRev;
+    rev = vulkanVersions.spirvHeadersRev or
+      vulkanVersions.spirvRev or vulkanVersions.sdkRev;
     hash = vulkanVersions.spirvHeadersHash;
   };
 
   nativeBuildInputs = [ cmake ];
 
   # https://github.com/KhronosGroup/SPIRV-Headers/issues/282
-  postPatch = ''
+  postPatch = lib.strings.optionalString (vulkanVersions.spirvHeadersIssue282 or true) ''
     substituteInPlace SPIRV-Headers.pc.in \
       --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
   '';
diff --git a/pkgs/development/vulkan/versions-latest.nix b/pkgs/development/vulkan/versions-latest.nix
index 9fc80e76828a..863e3ded1a73 100644
--- a/pkgs/development/vulkan/versions-latest.nix
+++ b/pkgs/development/vulkan/versions-latest.nix
@@ -8,11 +8,16 @@ rec {
   glslangRev = glslangVersion;
   glslangHash = "sha256-U45/7G02o82EP4zh7i2Go0VCnsO1B7vxDwIokjyo5Rk=";
 
+  # Context: https://github.com/NixOS/nixpkgs/pull/229749
+  spirvHeadersVersion = "unstable-2023-04-27";
+  spirvHeadersRev = "7f1d2f4158704337aff1f739c8e494afc5716e7e";
+  spirvHeadersIssue282 = false;
+
   # Same version as SDK
   spirvVersion = "1.3.243.0";
   spirvRev = "sdk-${spirvVersion}";
   spirvCrossHash = "sha256-snxbTI4q0YQq8T5NQD3kcsN59iJnhlLiu1Fvr+fCDeQ=";
-  spirvHeadersHash = "sha256-VOq3r6ZcbDGGxjqC4IoPMGC5n1APUPUAs9xcRzxdyfk=";
+  spirvHeadersHash = "sha256-DHOYIZQqP5uWDYdb+vePpMBaQDOCB5Pcg8wPBMF8itk=";
   spirvToolsHash = "sha256-l44Ru0WjROQEDNU/2YQJGti1uDZP9osRdfsXus5EGX0=";
 
   vulkanVersion = "1.3.249";
