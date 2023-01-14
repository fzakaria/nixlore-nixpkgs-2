From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sat, 14 Jan 2023 11:10:04 +0000
Message-ID: <210682.patch.73b7c4aa0fcf@nixpkgs.nixlore.dev>
In-Reply-To: <210682@nixpkgs.nixlore.dev>
References: <210682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210682/commits/73b7c4aa0fcf5128ce1aeaf082b82a03a877b079
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gti/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/gti/default.nix b/pkgs/tools/misc/gti/default.nix
index e112b4edade6..0246421e7fdc 100644
--- a/pkgs/tools/misc/gti/default.nix
+++ b/pkgs/tools/misc/gti/default.nix
@@ -2,7 +2,9 @@
 , stdenv
 , fetchFromGitHub
 , installShellFiles
-}: stdenv.mkDerivation rec {
+}:
+
+stdenv.mkDerivation rec {
   pname = "gti";
   version = "1.8.0";
 
@@ -24,7 +26,9 @@
   installPhase = ''
     install -D gti $out/bin/gti
     installManPage gti.6
-    installShellCompletion completions/gti.{bash,zsh}
+    installShellCompletion --cmd gti \
+      --bash completions/gti.bash \
+      --zsh completions/gti.zsh
   '';
 
   meta = with lib; {
