From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qovery-cli: add version test and shell completion
Date: Mon, 05 Sep 2022 07:04:08 +0000
Message-ID: <189816.patch.6d492c330d17@nixpkgs.nixlore.dev>
In-Reply-To: <189816@nixpkgs.nixlore.dev>
References: <189816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189816/commits/6d492c330d17242d4141802b7810ed7c5206d548
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/qovery-cli/default.nix | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/qovery-cli/default.nix b/pkgs/tools/admin/qovery-cli/default.nix
index c033f1493023..e547b2470785 100644
--- a/pkgs/tools/admin/qovery-cli/default.nix
+++ b/pkgs/tools/admin/qovery-cli/default.nix
@@ -1,6 +1,9 @@
-{ lib
-, buildGoModule
+{ buildGoModule
 , fetchFromGitHub
+, installShellFiles
+, lib
+, qovery-cli
+, testers
 }:
 
 buildGoModule rec {
@@ -16,6 +19,20 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-4TY7/prMbvw5zVPJRoMLg7Omrxvh1HPGsdz1wqPn4uU=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd ${pname} \
+      --bash <($out/bin/${pname} completion bash) \
+      --fish <($out/bin/${pname} completion fish) \
+      --zsh <($out/bin/${pname} completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = qovery-cli;
+    command = "HOME=$(mktemp -d); ${pname} version";
+  };
+
   meta = with lib; {
     description = "Qovery Command Line Interface";
     homepage = "https://github.com/Qovery/qovery-cli";
