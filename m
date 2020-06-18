From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fedora-coreos-config-transpiler: use buildGoModule
Date: Thu, 18 Jun 2020 18:16:32 +0000
Message-ID: <91057.patch.05c559cbc9b8@nixpkgs.nixlore.dev>
In-Reply-To: <91057@nixpkgs.nixlore.dev>
References: <91057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91057/commits/05c559cbc9b8f63ab4286c1b3a83b00ccbfeec90
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fedora-coreos-config-transpiler/default.nix     | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix b/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix
index 44e9571aa2b0..787ca7957914 100644
--- a/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix
+++ b/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix
@@ -1,13 +1,11 @@
-{ lib, fetchFromGitHub, buildGoPackage }:
+{ lib, fetchFromGitHub, buildGoModule }:
 
 with lib;
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "fcct";
   version = "0.6.0";
 
-  goPackagePath = "github.com/coreos/fcct";
-
   src = fetchFromGitHub {
     owner = "coreos";
     repo = "fcct";
@@ -15,8 +13,13 @@ buildGoPackage rec {
     sha256 = "18hmnip1s0smp58q500p8dfbrmi4i3nsyq22ri5cs53wbvz3ih1l";
   };
 
+  deleteVendor = true;
+  vendorSha256 = "0qqkaskmyxgwv9qg3y5lckqf6nchn3bxp69fyqdbvki65p445608";
+
+  subPackages = [ "internal" ];
+
   buildFlagsArray = ''
-    -ldflags=-X ${goPackagePath}/internal/version.Raw=v${version}
+    -ldflags=-X github.com/coreos/fcct/internal/version.Raw=v${version}
   '';
 
   postInstall = ''
