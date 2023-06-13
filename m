From: "Sridhar Ratnakumar" <3998+srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] process-compose: wrap in `pkgs.bash`
Date: Tue, 13 Jun 2023 17:58:54 +0000
Message-ID: <237601.patch.7151f9caaa99@nixpkgs.nixlore.dev>
In-Reply-To: <237601@nixpkgs.nixlore.dev>
References: <237601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237601/commits/7151f9caaa99ee564aa79e300ef8e71839d7c109
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, process-compose when run a bare system (eg: nixosTest) without bash on PATH will fail. cf. https://github.com/Platonic-Systems/process-compose-flake/issues/19
---
 pkgs/applications/misc/process-compose/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/misc/process-compose/default.nix b/pkgs/applications/misc/process-compose/default.nix
index 8f8fff9c7f76..e4c9a4da3da8 100644
--- a/pkgs/applications/misc/process-compose/default.nix
+++ b/pkgs/applications/misc/process-compose/default.nix
@@ -1,7 +1,10 @@
 { lib
+, bash
+, coreutils
 , buildGoModule
 , fetchFromGitHub
 , installShellFiles
+, makeWrapper
 }:
 
 let config-module = "github.com/f1bonacc1/process-compose/src/config";
@@ -41,6 +44,7 @@ buildGoModule rec {
 
   nativeBuildInputs = [
     installShellFiles
+    makeWrapper
   ];
 
   vendorHash = "sha256-9RvVBup07FHCjfV/Q6ryU28inqydL/pMGVUfbo2OG5s=";
@@ -54,6 +58,10 @@ buildGoModule rec {
       --bash <($out/bin/process-compose completion bash) \
       --zsh <($out/bin/process-compose completion zsh) \
       --fish <($out/bin/process-compose completion fish)
+
+    # process-compose looks up bash at runtime.
+    # Also add coreutils because most programs need it.
+    wrapProgram $out/bin/process-compose --set PATH "${lib.makeBinPath [ bash coreutils ]}"
   '';
 
   meta = with lib; {
