From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] konf: 0.3.0 -> 0.4.0
Date: Sun, 25 Sep 2022 17:32:51 +0000
Message-ID: <192918.patch.ec9354d03a86@nixpkgs.nixlore.dev>
In-Reply-To: <192918@nixpkgs.nixlore.dev>
References: <192918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192918/commits/ec9354d03a86233ad8f103f2ea0e39d2885b4755
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Fix version
* Add version test
* Add shell completion for bash, zsh
---
 pkgs/development/tools/konf/default.nix | 28 ++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/konf/default.nix b/pkgs/development/tools/konf/default.nix
index dd7e4d2a97b0..54e0ae1cb0a5 100644
--- a/pkgs/development/tools/konf/default.nix
+++ b/pkgs/development/tools/konf/default.nix
@@ -1,22 +1,44 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, installShellFiles
+, testers
+, konf
 }:
 
 buildGoModule rec {
   pname = "konf";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "SimonTheLeg";
     repo = "konf-go";
     rev = "v${version}";
-    hash = "sha256-n8WJyihpbtci8Q6zUapwrpTrVZVAS53OpnwAsv6w1FY=";
+    hash = "sha256-8TXr/jYMl3NLERtLkm7qG97IL/idz4xxP0g0LEy4/j8=";
   };
 
   vendorHash = "sha256-sB3j19HrTtaRqNcooqNy8vBvuzxxyGDa7MOtiGoVgN8=";
 
-  ldflags = [ "-s" "-w" ];
+  ldflags = [
+    "-s" "-w"
+    "-X github.com/simontheleg/konf-go/cmd.gitcommit=unknown"
+    "-X github.com/simontheleg/konf-go/cmd.builddate=unknown"
+    "-X github.com/simontheleg/konf-go/cmd.gitversion=${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    export HOME=$(mktemp -d)
+    $out/bin/konf-go completion bash > konf-go.bash
+    $out/bin/konf-go completion zsh > konf-go.zsh
+    installShellCompletion --cmd konf-go --bash konf-go.bash --zsh konf-go.zsh
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = konf;
+    command = "HOME=$(mktemp -d) ${konf}/bin/konf-go version";
+  };
 
   meta = with lib; {
     description = "Lightweight and blazing fast kubeconfig manager which allows to use different kubeconfigs at the same time";
