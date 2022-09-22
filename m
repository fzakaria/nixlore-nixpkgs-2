From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faas-cli: add shell completion and version test
Date: Thu, 22 Sep 2022 11:42:23 +0000
Message-ID: <192426.patch.7ab32908ccd7@nixpkgs.nixlore.dev>
In-Reply-To: <192426@nixpkgs.nixlore.dev>
References: <192426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192426/commits/7ab32908ccd7c62db86f919f4cb0f08577a68985
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/faas-cli/default.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/faas-cli/default.nix b/pkgs/development/tools/faas-cli/default.nix
index 0791bff17675..e5b1c05ea6dc 100644
--- a/pkgs/development/tools/faas-cli/default.nix
+++ b/pkgs/development/tools/faas-cli/default.nix
@@ -4,6 +4,9 @@
 , fetchFromGitHub
 , makeWrapper
 , git
+, installShellFiles
+, testers
+, faas-cli
 }:
 let
   faasPlatform = platform:
@@ -24,12 +27,10 @@ buildGoModule rec {
     sha256 = "sha256-iUS8bhTZc7oy7qy0ydmbVW3BNa/lZ2Q+kYefBKrNRyc=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  vendorSha256 = null;
 
   CGO_ENABLED = 0;
 
-  vendorSha256 = null;
-
   subPackages = [ "." ];
 
   ldflags = [
@@ -39,14 +40,25 @@ buildGoModule rec {
     "-X github.com/openfaas/faas-cli/commands.Platform=${faasPlatform stdenv.targetPlatform}"
   ];
 
+  nativeBuildInputs = [ makeWrapper installShellFiles ];
+
   postInstall = ''
     wrapProgram "$out/bin/faas-cli" \
       --prefix PATH : ${lib.makeBinPath [ git ]}
+
+    installShellCompletion --cmd metal \
+      --bash <($out/bin/faas-cli completion --shell bash) \
+      --zsh <($out/bin/faas-cli completion --shell zsh)
   '';
 
+  passthru.tests.version = testers.testVersion {
+    command = "${faas-cli}/bin/faas-cli version --short-version --warn-update=false";
+    package = faas-cli;
+  };
+
   meta = with lib; {
-    homepage = "https://github.com/openfaas/faas-cli";
     description = "Official CLI for OpenFaaS ";
+    homepage = "https://github.com/openfaas/faas-cli";
     license = licenses.mit;
     maintainers = with maintainers; [ welteki techknowlogick ];
   };
