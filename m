From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boulder: release-2019-10-13 -> release-2022-04-04
Date: Sun, 17 Apr 2022 00:45:13 +0000
Message-ID: <168993.patch.9e25718f7909@nixpkgs.nixlore.dev>
In-Reply-To: <168993@nixpkgs.nixlore.dev>
References: <168993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168993/commits/9e25718f790940431d6940a7ea4e58888dc8b3ec
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/boulder/default.nix | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/admin/boulder/default.nix b/pkgs/tools/admin/boulder/default.nix
index 706ac84afb33..b633b7a42a9f 100644
--- a/pkgs/tools/admin/boulder/default.nix
+++ b/pkgs/tools/admin/boulder/default.nix
@@ -1,30 +1,26 @@
-{ buildGoPackage
-, libtool
-, fetchFromGitHub
-, lib
-}:
-
-buildGoPackage rec{
+{ lib, fetchFromGitHub, buildGoModule }:
 
+buildGoModule rec{
   pname = "boulder";
-  version = "release-2019-10-13";
-
-  goPackagePath = "github.com/letsencrypt/boulder";
-
-  buildInputs = [ libtool ];
+  version = "release-2022-04-04";
 
   src = fetchFromGitHub {
     owner = "letsencrypt";
     repo = "boulder";
     rev = version;
-    sha256 = "0kis23dnjja6jp192rjpv2m9m2zmzfwhs93440nxg354k6fp8jdg";
+    sha256 = "sha256-4u9aX3AiuVBL7iFsxybn4jvTJyfz13RAxGpsd7Z+UYo=";
   };
 
+  vendorSha256 = null;
+
+  ldflags = [ "-s" "-w" ];
+
+  checkFlags = [ "-short" ];
+
   meta = {
     homepage = "https://github.com/letsencrypt/boulder";
     description = "An ACME-based CA, written in Go";
     license = [ lib.licenses.mpl20 ];
     maintainers = [ ];
   };
-
 }
