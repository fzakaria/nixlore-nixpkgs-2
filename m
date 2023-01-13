From: "Jeremy Gonyea" <jeremy.gonyea@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Restructured to use ddev's makefile
Date: Fri, 13 Jan 2023 20:39:07 +0000
Message-ID: <210579.patch.761678716dd1@nixpkgs.nixlore.dev>
In-Reply-To: <210579@nixpkgs.nixlore.dev>
References: <210579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210579/commits/761678716dd14cf0ee2f70865de2a716da72fc72
X-GitHub-Login: jgonyea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/ddev/default.nix           | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/virtualization/ddev/default.nix b/pkgs/applications/virtualization/ddev/default.nix
index 85a8df0821de..19a5e38ecfee 100644
--- a/pkgs/applications/virtualization/ddev/default.nix
+++ b/pkgs/applications/virtualization/ddev/default.nix
@@ -1,34 +1,34 @@
 { lib
-, buildGoPackage
+, bash
+, curl
 , docker
 , docker-compose
 , fetchFromGitHub
+, git
+, go
+, pkgs
+, stdenv
 , testers
 , ddev }:
 
-buildGoPackage rec {
+
+let
   pname = "ddev";
-  version = "1.21.4";
-  goPackagePath = "github.com/drud/ddev";
+  version = "1.21.6";
+in
 
+stdenv.mkDerivation {
+  name = pname;
+  version = version;
   src = fetchFromGitHub {
-    owner = "drud";
+    owner = "ddev";
     repo = pname;
     rev = "v${version}";
-    sha256 = "XmvknKHVN/qebJfdX2bL+CZ/czZ2H0OFJz7/ofySoeU=";
+    sha256 = "sha256-Wjg0Yxo/ulY6R6hhUMFvNZUSwpXENmAHU7GPbgdw7tw=";
   };
-
-  vendorHash = null;
-
-  ldflags = [
-    "-s" "-w"
-    "-X github.com/drud/ddev/pkg/versionconstants.DdevVersion=${src.rev}"
-  ];
-
-  buildInputs = [
-    docker
-    docker-compose
-  ];
+  buildInputs = [ bash curl git go ];
+  makeFLags = [ "SHELL=${bash}/bin/bash" ];
+  buildFlags = ["build"];
 
   passthru.tests.version = testers.testVersion {
     package = ddev;
