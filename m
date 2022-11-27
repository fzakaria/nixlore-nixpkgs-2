From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hsa-amd-aqlprofile: init at 5.3.3
Date: Sun, 27 Nov 2022 10:53:32 +0000
Message-ID: <203226.patch.182c27e02f00@nixpkgs.nixlore.dev>
In-Reply-To: <203226@nixpkgs.nixlore.dev>
References: <203226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203226/commits/182c27e02f00e36b9b26594b7ae37e11e5333c28
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/hsa-amd-aqlprofile/default.nix  | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/libraries/hsa-amd-aqlprofile/default.nix

diff --git a/pkgs/development/libraries/hsa-amd-aqlprofile/default.nix b/pkgs/development/libraries/hsa-amd-aqlprofile/default.nix
new file mode 100644
index 000000000000..fc29b72a0157
--- /dev/null
+++ b/pkgs/development/libraries/hsa-amd-aqlprofile/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchurl
+, dpkg
+, hip
+}:
+
+# This is currently closed-source...
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hsa-amd-aqlprofile";
+  rocmVersion = "5.3.3";
+  modVersion = with lib.strings; concatStrings (intersperse "0" (splitString "." finalAttrs.rocmVersion));
+  magicVersion = "99";
+  ubuntuVersion = "22.04";
+  version = finalAttrs.rocmVersion;
+
+  src = fetchurl {
+    url = "https://repo.radeon.com/rocm/apt/${finalAttrs.rocmVersion}/pool/main/h/${finalAttrs.pname}/${finalAttrs.pname}_1.0.0.${finalAttrs.modVersion}-${finalAttrs.magicVersion}~${finalAttrs.ubuntuVersion}_amd64.deb";
+    hash = "sha256-abTy+5AKbgpM4g2OgUd3LY5oFHJ1raOCwUU0JG6cuZc=";
+  };
+
+  nativeBuildInputs = [ dpkg ];
+
+  unpackPhase = ''
+    dpkg -x $src ./
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    mv opt/rocm-${finalAttrs.rocmVersion}/* $out
+    patchelf --set-rpath ${lib.makeLibraryPath [ hip stdenv.cc.cc ]} $out/lib/lib${finalAttrs.pname}64.so.1.0.${finalAttrs.modVersion}
+  '';
+
+  meta = with lib; {
+    description = "AQLPROFILE library for AMD HSA runtime API extension support";
+    homepage = "https://docs.amd.com";
+    license = with licenses; [ unfree ];
+    maintainers = teams.rocm.members;
+    broken = finalAttrs.rocmVersion != hip.version;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7a775f04035..738eecfbcd60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14936,6 +14936,8 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
+  hsa-amd-aqlprofile = callPackage ../development/libraries/hsa-amd-aqlprofile { };
+
   clang-ocl = callPackage ../development/libraries/clang-ocl {
     inherit (llvmPackages_rocm) clang;
   };
