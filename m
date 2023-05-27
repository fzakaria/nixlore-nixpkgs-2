From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ena: 2.8.3 -> 2.8.6
Date: Sat, 27 May 2023 09:36:50 +0000
Message-ID: <234396.patch.8373e285dd3c@nixpkgs.nixlore.dev>
In-Reply-To: <234396@nixpkgs.nixlore.dev>
References: <234396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234396/commits/8373e285dd3cce587e024ce5c81e97f9bcc93fd3
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ena/default.nix | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index a7843ee3894c..63a27e06422e 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -1,16 +1,36 @@
-{ lib, stdenv, fetchFromGitHub, kernel }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, kernel }:
 
 stdenv.mkDerivation rec {
-  version = "2.8.3";
+  version = "2.8.6";
   name = "ena-${version}-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "amzn";
     repo = "amzn-drivers";
     rev = "ena_linux_${version}";
-    sha256 = "sha256-Z5BCqqC4FNKHqpocJ6CsHwhh5sszj5QfxiN6+Dkaqek=";
+    hash = "sha256-clRu+ecK/Je0kvlAAm6qCJqMyvZv0C88YIGDImhRhKA=";
   };
 
+  patches = [
+    # kernel 6.2/6.3 support, https://github.com/amzn/amzn-drivers/issues/270
+    (fetchpatch {
+      name = "devlink_6_2_fix.patch";
+      url = "https://github.com/amzn/amzn-drivers/files/11559312/devlink_6_2_fix.patch";
+      hash = "sha256-Nc71u91G0dL+ld6ovqjHaE6X2TxduWeQYr5K0KdoA3Q=";
+    })
+    (fetchpatch {
+      name = "devlink_6_3_fix.patch";
+      url = "https://github.com/amzn/amzn-drivers/files/11559314/devlink_6_3_fix.patch";
+      hash = "sha256-aEQTbwHC1DcDrtj188eoGzi3GU9MXnwIxuJW4L7qb/I=";
+    })
+    # kernel 6.2+ support, https://github.com/amzn/amzn-drivers/issues/269
+    (fetchpatch {
+      name = "phc_kernel_6_2_fix.patch";
+      url = "https://github.com/amzn/amzn-drivers/files/11504862/phc_kernel_6_2_fix.patch";
+      hash = "sha256-/EBkISwXMd7t4WZjsG9KVP6vncFwcZq1QBsxQLXyWsY=";
+    })
+  ];
+
   hardeningDisable = [ "pic" ];
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
