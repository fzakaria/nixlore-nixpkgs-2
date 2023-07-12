From: "Varun Madiath" <git@madiathv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rtx: Add updateScript
Date: Wed, 12 Jul 2023 16:47:31 +0000
Message-ID: <243104.patch.5490a186b451@nixpkgs.nixlore.dev>
In-Reply-To: <243104@nixpkgs.nixlore.dev>
References: <243104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243104/commits/5490a186b4510ad41a1d080bfccd57d0ed64da2e
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rtx/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/rtx/default.nix b/pkgs/tools/misc/rtx/default.nix
index 53698f0d19ac..b70db4261d34 100644
--- a/pkgs/tools/misc/rtx/default.nix
+++ b/pkgs/tools/misc/rtx/default.nix
@@ -1,4 +1,5 @@
 { lib
+, nix-update-script
 , rustPlatform
 , fetchFromGitHub
 , installShellFiles
@@ -53,6 +54,10 @@ rustPlatform.buildRustPackage rec {
       --zsh ./completions/_rtx
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     homepage = "https://github.com/jdxcode/rtx";
     description = "Polyglot runtime manager (asdf rust clone)";
