From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsql: 0.3.1 -> 0.4.0
Date: Sat, 16 Apr 2022 07:49:47 +0000
Message-ID: <168890.patch.44ad2f72ec25@nixpkgs.nixlore.dev>
In-Reply-To: <168890@nixpkgs.nixlore.dev>
References: <168890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168890/commits/44ad2f72ec25f5e6245c32df5ecb67faf2bb648d
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fsql/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/fsql/default.nix b/pkgs/tools/misc/fsql/default.nix
index dac33eaedb30..49211f416d67 100644
--- a/pkgs/tools/misc/fsql/default.nix
+++ b/pkgs/tools/misc/fsql/default.nix
@@ -1,18 +1,20 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "fsql";
-  version = "0.3.1";
-
-  goPackagePath = "github.com/kshvmdn/fsql";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "kshvmdn";
     repo = "fsql";
     rev = "v${version}";
-    sha256 = "1accpxryk4744ydfrqc3la5k376ji11yr84n66dz5cx0f3n71vmz";
+    sha256 = "sha256-/9X1ag18epFjEfB+TbRsHPCZRZblV0ohvDlZ523kXXc=";
   };
 
+  vendorSha256 = "sha256-h75iQSpHZqc0QNOZWHU1l6xsHB8ClfWXYo1jVMzX72Q=";
+
+  ldflags = [ "-s" "-w" ];
+
   meta = with lib; {
     description = "Search through your filesystem with SQL-esque queries";
     homepage = "https://github.com/kshvmdn/fsql";
@@ -20,5 +22,4 @@ buildGoPackage rec {
     maintainers = with maintainers; [ pSub ];
     platforms = platforms.unix;
   };
-
 }
