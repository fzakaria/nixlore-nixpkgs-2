From: "Walter Meiren" <valters.meirens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumi: 3.49.0 -> 3.50.2
Date: Tue, 03 Jan 2023 14:28:22 +0000
Message-ID: <208883.patch.a82ec53b9596@nixpkgs.nixlore.dev>
In-Reply-To: <208883@nixpkgs.nixlore.dev>
References: <208883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208883/commits/a82ec53b9596bbba67809af3e2267b74f9365baf
X-GitHub-Login: meierw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index ddfbfee6107f..790b5e9ed423 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -14,19 +14,19 @@
 
 buildGoModule rec {
   pname = "pulumi";
-  version = "3.49.0";
+  version = "3.50.2";
 
   # Used in pulumi-language packages, which inherit this prop
-  sdkVendorHash = "sha256-gM3VpX6r/BScUyvk/XefAfbx0qYzdzSBGaWZN+89BS8=";
+  sdkVendorHash = "sha256-+qnB55zIrxYkzeGrHJtBceam3shSMqc3TO4UNHbR8Z4=";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-WO+bTkTIAyaXl3nYwsMUTdovsYibivfGsKz6A7wj2zM=";
+    hash = "sha256-sdFy9gdjKhxLANvVMy7fVa+lamlF9XbW+yOYsgPzCqY=";
   };
 
-  vendorSha256 = "sha256-q7ZusTYD8l2RyiwP/Wf6dP6AoosWEwpaylbdhfE5cUA=";
+  vendorSha256 = "sha256-2zm95UfvXu5gbTxG5dcaQI1XOj80BuJaUS+HGnd1cN0=";
 
   sourceRoot = "source/pkg";
 
@@ -78,6 +78,13 @@ buildGoModule rec {
     export PULUMI_HOME=$(mktemp -d)
   '';
 
+  postPatch = ''
+    # Relies on dir structure which is not present at nix package build time
+    substituteInPlace testing/integration/program_test.go \
+      --replace "TestGoModEdits" \
+                "SkipTestGoModEdits"
+  '';
+
   # Allow tests that bind or connect to localhost on macOS.
   __darwinAllowLocalNetworking = true;
 
