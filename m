From: =?utf-8?q?Andreas_St=C3=BChrk?= <andy@hammerhartes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pulumi: fix hash
Date: Fri, 14 Oct 2022 19:15:05 +0000
Message-ID: <196039.patch.46505dfb373a@nixpkgs.nixlore.dev>
In-Reply-To: <196039@nixpkgs.nixlore.dev>
References: <196039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196039/commits/46505dfb373aea0a433021c7d50baa2e8149ee99
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pulumi/default.nix         | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
index 52a3cbcf91af..408f5c5bd443 100644
--- a/pkgs/development/python-modules/pulumi/default.nix
+++ b/pkgs/development/python-modules/pulumi/default.nix
@@ -25,6 +25,21 @@
 }:
 let
   data = import ./data.nix {};
+
+  # Pulumi uses a pinned version because tests didn't pass with later versions, see
+  # https://github.com/pulumi/pulumi/issues/10301
+  grpcio-1_47 = grpcio.overrideAttrs (finalAttrs: previousAttrs: rec {
+    src = fetchFromGitHub {
+      owner = "grpc";
+      repo = "grpc";
+      rev = "v${version}";
+      hash = "sha256-fMYAos0gQelFMPkpR0DdKr4wPX+nhZSSqeaU4URqgto=";
+      fetchSubmodules = true;
+    };
+
+    version = "1.47.0";
+  });
+
 in
 buildPythonPackage rec {
   pname = "pulumi";
@@ -35,14 +50,14 @@ buildPythonPackage rec {
     owner = "pulumi";
     repo = "pulumi";
     rev = "v${pulumi-bin.version}";
-    sha256 = "sha256-vqEZEHTpJV65a3leWwYhyi3dzAsN67BXOvk5hnTPeuI=";
+    sha256 = "sha256-LbPXCwU6aJp+z5scfej5Reo2X8QUvZpASWkcDBBF1J0=";
   };
 
   propagatedBuildInputs = [
     semver
     protobuf
     dill
-    grpcio
+    grpcio-1_47
     pyyaml
     six
   ];
