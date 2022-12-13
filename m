From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pulumi: disable flaky test `TestPendingDeleteOrder`
Date: Tue, 13 Dec 2022 18:24:51 +0000
Message-ID: <205951.patch.0227ca4e88d1@nixpkgs.nixlore.dev>
In-Reply-To: <205951@nixpkgs.nixlore.dev>
References: <205951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205951/commits/0227ca4e88d13340aa2d2ff708262dc56f0b7625
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index f65c76160c1a..d487d60437b1 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -43,6 +43,11 @@ buildGoModule rec {
 
   doCheck = true;
 
+  disabledTests = [
+    # Flaky test
+    "TestPendingDeleteOrder"
+  ];
+
   checkInputs = [
     git
   ];
@@ -63,6 +68,9 @@ buildGoModule rec {
     # Code generation tests also download dependencies from network
     rm codegen/{docs,dotnet,go,nodejs,python,schema}/*_test.go
     rm -R codegen/{dotnet,go,nodejs,python}/gen_program_test
+
+    # Only run tests not marked as disabled
+    buildFlagsArray+=("-run" "[^(${lib.concatStringsSep "|" disabledTests})]")
   '' + lib.optionalString stdenv.isDarwin ''
     export PULUMI_HOME=$(mktemp -d)
   '';
