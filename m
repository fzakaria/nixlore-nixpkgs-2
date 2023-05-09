From: "Johann Wagner" <johann.wagner@wobcom.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated cve-bin-tool to 3.2
Date: Tue, 09 May 2023 08:18:26 +0000
Message-ID: <230830.patch.f85174fb9783@nixpkgs.nixlore.dev>
In-Reply-To: <230830@nixpkgs.nixlore.dev>
References: <230830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230830/commits/f85174fb9783d6c779a6a4b61a7af96d31765ed2
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cve-bin-tool/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
index 94a7ce224097..07e7147d0673 100644
--- a/pkgs/tools/security/cve-bin-tool/default.nix
+++ b/pkgs/tools/security/cve-bin-tool/default.nix
@@ -24,16 +24,18 @@
 , xmlschema
 , setuptools
 , packaging
+, cvss
+, google-cloud-sdk
 }:
 buildPythonApplication rec {
   pname = "cve-bin-tool";
-  version = "3.1.2";
+  version = "3.2";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "cve-bin-tool";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-P2GhGQxa6Y8BmMqFHXSfmqN58E1FbXD9Ndwwr+upK8Q=";
+    sha256 = "sha256-QOnWt6iit0/F6d/MfZ8qJqDuT3IHh0Qjs6BcJkI/CBw=";
   };
 
   # Wants to open a sqlite database, access the internet, etc
@@ -63,6 +65,8 @@ buildPythonApplication rec {
     setuptools
     xmlschema
     packaging
+    cvss
+    google-cloud-sdk
   ];
 
   nativeCheckInputs = [
@@ -73,9 +77,17 @@ buildPythonApplication rec {
     "cve_bin_tool"
   ];
 
-  # required until https://github.com/intel/cve-bin-tool/pull/1665 is merged
   postPatch = ''
+    # Since we disabled the tests for this, we do not care about pytest dependencies.
     sed '/^pytest/d' -i requirements.txt
+
+    # This is used to upload and download data to GCE via the gsutil binary.
+    # Therefore, this is not really a needed python dependency, therefore we just install google-cloud-sdk and
+    # remove this dependency.
+    sed '/^gsutil/d' -i requirements.txt
+
+    # This was solved in https://github.com/intel/cve-bin-tool/pull/2432, but never released from requirements.txt
+    sed 's/^packaging<22.0/packaging/i' -i requirements.txt
   '';
 
   meta = with lib; {
