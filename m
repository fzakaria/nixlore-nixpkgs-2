From: "Danielle Lancashire" <dani@builds.terrible.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packer: migrate to buildGoModule
Date: Thu, 01 Apr 2021 13:21:44 +0000
Message-ID: <118248.patch.2112a55cafa4@nixpkgs.nixlore.dev>
In-Reply-To: <118248@nixpkgs.nixlore.dev>
References: <118248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118248/commits/2112a55cafa4e398d45106f82183050cacf1f604
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/packer/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/packer/default.nix b/pkgs/development/tools/packer/default.nix
index 073e7eb27f8c..8331e3b92a79 100644
--- a/pkgs/development/tools/packer/default.nix
+++ b/pkgs/development/tools/packer/default.nix
@@ -1,12 +1,9 @@
-{ lib, buildGoPackage, fetchFromGitHub, installShellFiles }:
-buildGoPackage rec {
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
   pname = "packer";
   version = "1.7.1";
 
-  goPackagePath = "github.com/hashicorp/packer";
-
-  subPackages = [ "." ];
-
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "packer";
@@ -14,12 +11,16 @@ buildGoPackage rec {
     sha256 = "sha256-PZwKvb43Xf8HaC148Xo076u3sP53nwC4fJ2X7HU0gDo=";
   };
 
+  vendorSha256 = null;
+
+  subPackages = [ "." ];
+
   buildFlagsArray = [ "-ldflags=-s -w" ];
 
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
-    installShellCompletion --zsh go/src/${goPackagePath}/contrib/zsh-completion/_packer
+    installShellCompletion --zsh contrib/zsh-completion/_packer
   '';
 
   meta = with lib; {
