From: "Marek Mahut" <marek.mahut@fivebinaries.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Fri, 18 Dec 2020 11:52:37 +0000
Message-ID: <107147.patch.32ea1158f283@nixpkgs.nixlore.dev>
In-Reply-To: <107147@nixpkgs.nixlore.dev>
References: <107147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107147/commits/32ea1158f283f460549452cf263ab90712656ad7
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../cluster/terraform-providers/checkly/default.nix         | 6 ++++--
 .../networking/cluster/terraform-providers/default.nix      | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/checkly/default.nix b/pkgs/applications/networking/cluster/terraform-providers/checkly/default.nix
index 6c0f13c4fc63..9fc5f0893fe4 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/checkly/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/checkly/default.nix
@@ -13,9 +13,11 @@ buildGoModule rec {
 
   vendorSha256 = "1k4rpin0ijs31hlfcrgyz97yll89ff6lbnkkscyfiw61xcsz6mhm";
 
-  postInstall = "mv $out/bin/terraform-provider-checkly{,_v${version}}";
+  postInstall = ''
+    mv $out/bin/terraform-provider-checkly{,_v${version}}
+  '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = "https://github.com/checkly/terraform-provider-checkly";
     description = "Terraform provider for Checkly";
     license = licenses.mit;
diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index 9d9bf8cf1265..36d7b43e7650 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -55,7 +55,7 @@ let
 
     # Packages that don't fit the default model
     ansible = callPackage ./ansible {};
-    checkly = callPackage ./checkly {};
+    checkly = callPackage ./checkly { };
     cloudfoundry = callPackage ./cloudfoundry {};
     elasticsearch = callPackage ./elasticsearch {};
     gandi = callPackage ./gandi {};
