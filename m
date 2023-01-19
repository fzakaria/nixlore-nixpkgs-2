From: "Derek LaHousse" <derek@seaofdirac.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] samueldr suggestions
Date: Thu, 19 Jan 2023 23:14:00 +0000
Message-ID: <211673.patch.76d2d7953fc4@nixpkgs.nixlore.dev>
In-Reply-To: <211673@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673/commits/76d2d7953fc4dd6fdd1ca13a614a685fb5c11188
X-GitHub-Login: ManoftheSea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  6 ++++++
 pkgs/misc/mox-boot-builder/default.nix | 30 +++++++++++++-------------
 2 files changed, 21 insertions(+), 15 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3f534813908c..54800eb05bdc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16367,4 +16367,10 @@
     github = "franzmondlichtmann";
     githubId = 105480088;
   };
+  ManoftheSea = {
+    name = "Derek LaHousse";
+    email = "dlahouss@mtu.edu";
+    github = "ManoftheSea";
+    githubId = 8259405;
+  };
 }
diff --git a/pkgs/misc/mox-boot-builder/default.nix b/pkgs/misc/mox-boot-builder/default.nix
index 01ee14d4635d..99894aff2ce6 100644
--- a/pkgs/misc/mox-boot-builder/default.nix
+++ b/pkgs/misc/mox-boot-builder/default.nix
@@ -1,36 +1,36 @@
 { stdenv
 , lib
-, fetchgit
+, fetchFromGitLab
 , buildPackages
-, pkgsCross
 }:
 
 stdenv.mkDerivation rec {
-  pname = "mox-boot-builder";
-  version = "v2022.08.30";
-  src = fetchgit {
-    url = "https://gitlab.nic.cz/turris/mox-boot-builder.git";
+  pname = "nic-cz-armada-bl32-unsigned-firmware";
+  version = "v2022.06.11-7-g0290b2c";
+  src = fetchFromGitLab {
+    domain = "gitlab.nic.cz";
+    owner = "turris";
+    repo = "mox-boot-builder";
     rev = "0290b2cd9e14041ef7bcd267840f30d6c0a92ceb";
     hash = "sha256-ZlbgJj/KgiDcF7Jl+wdNJi7iSivBIGF0W1qbrcIWBvk=";
     fetchSubmodules = false;
   };
 
-  installDir = "$out";
-
-  nativeBuildInputs = [ pkgsCross.arm-embedded.stdenv.cc ];
+  nativeBuildInputs = [ 
+    buildPackages.stdenv.cc
+  ];
 
   makeFlags = [
     "CROSS_CM3=${buildPackages.gcc-arm-embedded}/bin/arm-none-eabi-"
+    "WTMI_VERSION=${version}"
     "wtmi_app.bin"
   ];
 
-  filesToInstall = ["wtmi_app.bin"];
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p ${installDir}
-    cp ${lib.concatStringsSep " " filesToInstall} ${installDir}
+    mkdir -p $out
+    cp wtmi_app.bin $out
 
     runHook postInstall
   '';
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
         This package contains firmware source code for a3700 chips by Marvell
     '';
     license = licenses.unfreeRedistributableFirmware;
-    maintainers = [];
-    platforms = platforms.linux;
+    maintainers = with maintainers; [ manofthesea ];
+    platforms = ["aarch64-linux"];
   };
 }
