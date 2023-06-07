From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nc4nix: unstable-2023-06-05 -> unstable-2023-06-06
Date: Wed, 07 Jun 2023 13:11:30 +0000
Message-ID: <236451.patch.7a313cca9b32@nixpkgs.nixlore.dev>
In-Reply-To: <236451@nixpkgs.nixlore.dev>
References: <236451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236451/commits/7a313cca9b322d6adcf75a52ceebdd82b9f3a3e1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e823a7605d0d1d27749d4bfd5245030a16a71575)
---
 pkgs/development/tools/nc4nix/default.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/nc4nix/default.nix b/pkgs/development/tools/nc4nix/default.nix
index 84c7c2bb7602..c8bddd684925 100644
--- a/pkgs/development/tools/nc4nix/default.nix
+++ b/pkgs/development/tools/nc4nix/default.nix
@@ -8,30 +8,23 @@
 
 buildGoModule rec {
   pname = "nc4nix";
-  version = "unstable-2023-06-05";
+  version = "unstable-2023-06-06";
 
   src = fetchFromGitHub {
     owner = "helsinki-systems";
     repo = "nc4nix";
-    rev = "b7fa87cb9b21aceaf0cb0f9b612dde4f91ca6655";
-    sha256 = "sha256-fVB8l1HyBL7Xq99MgsnnlU4a+ZM7R1ImsAg4czajwCA=";
+    rev = "3e015450726533770fd00e2771530cbe90f40517";
+    sha256 = "sha256-i3lx5Q+EswtimdRMZ0OPMWh01kBK9q+UI1pY6j/ZhuY=";
   };
 
   patches = [
     # Switch hash calculation method
     # https://github.com/helsinki-systems/nc4nix/pull/3
     (fetchpatch {
-      url = "https://github.com/helsinki-systems/nc4nix/commit/88c182fbdddef148e086fa86438dcd72208efd75.patch";
-      sha256 = "sha256-zAF0+t9wHrKhhyD0+/d58BiaavLHfxO8X5J6vNlEWx0=";
+      url = "https://github.com/helsinki-systems/nc4nix/commit/a7bca4793cc12e87d381f12f6f8c00ae2ca02893.patch";
+      sha256 = "sha256-0JxyhSQLtlgLtsMv82wMjQHGdmOoQ2dcPPNAw2cFByE=";
       name = "switch_hash_calculation_method.patch";
     })
-     # Add package selection command line argument
-     # https://github.com/helsinki-systems/nc4nix/pull/2
-    (fetchpatch {
-      url = "https://github.com/helsinki-systems/nc4nix/pull/2/commits/449eec89538df4e92106d06046831202eb84a1db.patch";
-      sha256 = "sha256-qAAbR1G748+2vwwfAhpe8luVEIKNGifqXqTV9QqaUFc=";
-      name = "add_package_selection_command_line_arg.patch";
-    })
   ];
 
   vendorSha256 = "sha256-uhINWxFny/OY7M2vV3ehFzP90J6Z8cn5IZHWOuEg91M=";
