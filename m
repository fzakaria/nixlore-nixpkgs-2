From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rex: install shell completions
Date: Fri, 13 Jan 2023 12:49:24 +0000
Message-ID: <210526.patch.702e2477ded7@nixpkgs.nixlore.dev>
In-Reply-To: <210526@nixpkgs.nixlore.dev>
References: <210526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210526/commits/702e2477ded7b3c1b1924a793e94923b753b3fa8
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/rex/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/rex/default.nix b/pkgs/tools/system/rex/default.nix
index 2bb67333121e..cf59a22cecee 100644
--- a/pkgs/tools/system/rex/default.nix
+++ b/pkgs/tools/system/rex/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, lib, fetchurl, perlPackages, rsync, ... }:
+{ pkgs, lib, fetchurl, perlPackages, rsync, installShellFiles, ... }:
 
 perlPackages.buildPerlPackage rec {
   pname = "Rex";
@@ -18,7 +18,7 @@ perlPackages.buildPerlPackage rec {
     rsync
   ];
 
-  nativeBuildInputs = with perlPackages; [ ParallelForkManager ];
+  nativeBuildInputs = with perlPackages; [ installShellFiles ParallelForkManager ];
 
   propagatedBuildInputs = with perlPackages; [
     AWSSignature4
@@ -44,6 +44,17 @@ perlPackages.buildPerlPackage rec {
 
   doCheck = false;
 
+  outputs = [ "out" ];
+
+  fixupPhase = ''
+    for sh in bash zsh; do
+      substituteInPlace ./share/rex-tab-completion.$sh \
+        --replace 'perl' "${pkgs.perl.withPackages (ps: [ ps.YAML ])}/bin/perl"
+    done
+    installShellCompletion --name _rex --zsh ./share/rex-tab-completion.zsh
+    installShellCompletion --name rex --bash ./share/rex-tab-completion.bash
+  '';
+
   meta = {
     homepage = "https://www.rexify.org";
     description = "The friendly automation framework";
