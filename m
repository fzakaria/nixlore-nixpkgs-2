From: "Rocky Breslow" <1774125+rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcm2niix: add DICOM validation tests
Date: Mon, 25 Apr 2022 17:51:30 +0000
Message-ID: <170299.patch.c9019ecc383b@nixpkgs.nixlore.dev>
In-Reply-To: <170299@nixpkgs.nixlore.dev>
References: <170299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170299/commits/c9019ecc383b4d0d11c5689e1c1677ed87296393
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/dcm2niix/default.nix      | 37 +++++++++++++++++++
 .../tests/dicom-validation/default.nix        | 32 ++++++++++++++++
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/applications/science/biology/dcm2niix/tests/dicom-validation/default.nix

diff --git a/pkgs/applications/science/biology/dcm2niix/default.nix b/pkgs/applications/science/biology/dcm2niix/default.nix
index 90eef027a842..a405b8246975 100644
--- a/pkgs/applications/science/biology/dcm2niix/default.nix
+++ b/pkgs/applications/science/biology/dcm2niix/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, callPackage
 , substituteAll
 , cmake
 , openjpeg
@@ -55,6 +56,42 @@ stdenv.mkDerivation rec {
     "-DZLIB_IMPLEMENTATION=Cloudflare"
   ];
 
+  passthru.tests = {
+    dcm-qa = callPackage ./tests/dicom-validation {
+      name = "${pname}-dcm-qa";
+
+      src = fetchFromGitHub {
+        owner = "neurolabusc";
+        repo = "dcm_qa";
+        # HEAD revision of the master branch on 2022-04-19.
+        rev = "bb457d98bdb320af3b9f29fad1c706788490dab8";
+        sha256 = "sha256-rlfChr/A45x1oxozZJxozS/rHUfXlLgmERDpPAx8LKA=";
+      };
+    };
+    dcm-qa-nih = callPackage ./tests/dicom-validation {
+      name = "${pname}-dcm-qa-nih";
+
+      src = fetchFromGitHub {
+        owner = "neurolabusc";
+        repo = "dcm_qa_nih";
+        # HEAD revision of the master branch on 2022-04-19.
+        rev = "aa82e560d5471b53f0d0332c4de33d88bf179157";
+        sha256 = "sha256-4Yjgs7UnpFv5KjVqWQXdfhKDhaSKQp7PUghmMoWC5KU=";
+      };
+    };
+    dcm-qa-uih = callPackage ./tests/dicom-validation {
+      name = "${pname}-dcm-qa-uih";
+
+      src = fetchFromGitHub {
+        owner = "neurolabusc";
+        repo = "dcm_qa_uih";
+        # HEAD revision of the master branch on 2022-04-19.
+        rev = "4c0e2b37430fa566a501bb65f35a9ad4089e71a9";
+        sha256 = "sha256-TtBfgL8XWUozS3XKFa4DVzM4y0o58oR9E56f7ANSDP4=";
+      };
+    };
+  };
+
   meta = with lib; {
     description = "DICOM to NIfTI converter";
     longDescription = ''
diff --git a/pkgs/applications/science/biology/dcm2niix/tests/dicom-validation/default.nix b/pkgs/applications/science/biology/dcm2niix/tests/dicom-validation/default.nix
new file mode 100644
index 000000000000..51ae731643a9
--- /dev/null
+++ b/pkgs/applications/science/biology/dcm2niix/tests/dicom-validation/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, fetchFromGitHub
+, dcm2niix
+, python
+, name
+, src
+}:
+
+stdenv.mkDerivation {
+  inherit name src;
+
+  nativeBuildInputs = [ dcm2niix python ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  doCheck = true;
+  dontFixup = true;
+
+  patchPhase = ''
+    patchShebangs batch.sh
+  '';
+
+  checkPhase = ''
+    ./batch.sh
+  '';
+
+  installPhase = ''
+    touch "$out"
+  '';
+
+  meta.timeout = 120;
+}
