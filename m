From: "Sebastian Krohn" <seb@ds.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: 1.0.11 -> 1.1.0
Date: Thu, 09 Dec 2021 13:01:19 +0000
Message-ID: <149847.patch.6ea51c7a0f78@nixpkgs.nixlore.dev>
In-Reply-To: <149847@nixpkgs.nixlore.dev>
References: <149847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149847/commits/6ea51c7a0f78bf6a3af619bc1c80ac0575d95b8a
X-GitHub-Login: dramaturg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform/default.nix           | 10 +++++++++-
 pkgs/top-level/all-packages.nix                        |  3 ++-
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 0d2ebc6bdba4..34e35602d659 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -204,6 +204,14 @@ rec {
     passthru = { inherit plugins; };
   };
 
+  terraform_1_1 = mkTerraform {
+    version = "1.1.0";
+    sha256 = "nnYMoQitqFbOjI8twDh9hWDb1qxMNNVy6wldxkyDKY0=";
+    vendorSha256 = "inPNvNUcil9X0VQ/pVgZdnnmn9UCfEz7qXiuKDj8RYM=";
+    patches = [ ./provider-path-0_15.patch ];
+    passthru = { inherit plugins; };
+  };
+
   # Tests that the plugins are being used. Terraform looks at the specific
   # file pattern and if the plugin is not found it will try to download it
   # from the Internet. With sandboxing enable this test will fail if that is
@@ -213,7 +221,7 @@ rec {
       mainTf = writeText "main.tf" ''
         resource "random_id" "test" {}
       '';
-      terraform = terraform_1_0.withPlugins (p: [ p.random ]);
+      terraform = terraform_1_1.withPlugins (p: [ p.random ]);
       test =
         runCommand "terraform-plugin-test" { buildInputs = [ terraform ]; } ''
           set -e
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 604b379eceaa..7fd67c5f7e42 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33138,10 +33138,11 @@ with pkgs;
     terraform_0_14
     terraform_0_15
     terraform_1_0
+    terraform_1_1
     terraform_plugins_test
     ;
 
-  terraform = terraform_1_0;
+  terraform = terraform_1_1;
   # deprecated
   terraform-full = terraform.full;
 
