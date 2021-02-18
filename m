From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ripgrep: Add installCheckPhase
Date: Thu, 18 Feb 2021 17:49:17 +0000
Message-ID: <113621.patch.e4744691a317@nixpkgs.nixlore.dev>
In-Reply-To: <113621@nixpkgs.nixlore.dev>
References: <113621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113621/commits/e4744691a3179c139a2c2dda180b685e21f4ee0a
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Convert test removed in dd63561bcbe5f7b86063c7c6e80fca5af487d801
to an installCheckPhase
---
 pkgs/tools/text/ripgrep/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
index 1d9f4aa4bdbe..6203fb3e7c66 100644
--- a/pkgs/tools/text/ripgrep/default.nix
+++ b/pkgs/tools/text/ripgrep/default.nix
@@ -37,6 +37,13 @@ rustPlatform.buildRustPackage rec {
     installShellCompletion --zsh complete/_rg
   '';
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    file="$(mktemp)"
+    echo "abc\nbcd\ncde" > "$file"
+    $out/bin/rg -N 'bcd' "$file" && $out/bin/rg -N 'cd' "$file"
+  '';
+
   meta = with lib; {
     description = "A utility that combines the usability of The Silver Searcher with the raw speed of grep";
     homepage = "https://github.com/BurntSushi/ripgrep";
