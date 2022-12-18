From: "Walter Meiren" <valters.meirens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumiPackages.pulumi-language-nodejs: 3.47.0 -> 3.49.0
Date: Sun, 18 Dec 2022 09:38:47 +0000
Message-ID: <206685.patch.e2488c88cb1e@nixpkgs.nixlore.dev>
In-Reply-To: <206685@nixpkgs.nixlore.dev>
References: <206685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206685/commits/e2488c88cb1e5c8bf0cfe2d62100a58d8035a51a
X-GitHub-Login: meierw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi-packages/default.nix                | 2 +-
 pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix | 4 ++--
 pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix | 4 ++--
 pkgs/tools/admin/pulumi/default.nix                         | 3 +++
 4 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/admin/pulumi-packages/default.nix b/pkgs/tools/admin/pulumi-packages/default.nix
index caf9ce9c581a..c1c76934945f 100644
--- a/pkgs/tools/admin/pulumi-packages/default.nix
+++ b/pkgs/tools/admin/pulumi-packages/default.nix
@@ -6,7 +6,7 @@ in
 {
   pulumi-aws-native = callPackage' ./pulumi-aws-native.nix { };
   pulumi-azure-native = callPackage' ./pulumi-azure-native.nix { };
-  pulumi-language-python = callPackage ./pulumi-language-python.nix { };
   pulumi-language-nodejs = callPackage ./pulumi-language-nodejs.nix { };
+  pulumi-language-python = callPackage ./pulumi-language-python.nix { };
   pulumi-random = callPackage' ./pulumi-random.nix { };
 }
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
index 828483c22859..c599d6e0a9d1 100644
--- a/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-language-nodejs.nix
@@ -4,13 +4,13 @@
 , nodejs
 }:
 buildGoModule rec {
-  inherit (pulumi) version src;
+  inherit (pulumi) version src sdkVendorHash;
 
   pname = "pulumi-language-nodejs";
 
   sourceRoot = "${src.name}/sdk";
 
-  vendorHash = "sha256-IZIdLmNGMFjRdkLPoE9UyON3pX/GBIgz/rv108v8iLY=";
+  vendorHash = sdkVendorHash;
 
   subPackages = [
     "nodejs/cmd/pulumi-language-nodejs"
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix
index 1bd996e88b41..2f0810b04b83 100644
--- a/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix
@@ -4,13 +4,13 @@
 , python3
 }:
 buildGoModule rec {
-  inherit (pulumi) version src;
+  inherit (pulumi) version src sdkVendorHash;
 
   pname = "pulumi-language-python";
 
   sourceRoot = "${src.name}/sdk";
 
-  vendorHash = "sha256-gM3VpX6r/BScUyvk/XefAfbx0qYzdzSBGaWZN+89BS8=";
+  vendorHash = sdkVendorHash;
 
   postPatch = ''
     # Requires network
diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index d487d60437b1..ddfbfee6107f 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -16,6 +16,9 @@ buildGoModule rec {
   pname = "pulumi";
   version = "3.49.0";
 
+  # Used in pulumi-language packages, which inherit this prop
+  sdkVendorHash = "sha256-gM3VpX6r/BScUyvk/XefAfbx0qYzdzSBGaWZN+89BS8=";
+
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
