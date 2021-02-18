From: "Tim Steinbach" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/text/ripgrep/default.nix
Date: Thu, 18 Feb 2021 17:49:18 +0000
Message-ID: <113621.patch.8e6c5f1951f2@nixpkgs.nixlore.dev>
In-Reply-To: <113621@nixpkgs.nixlore.dev>
References: <113621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113621/commits/8e6c5f1951f28121e9dcbad3325f7c9b2a0ef32f
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/text/ripgrep/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
index 6203fb3e7c66..04f0cb59c038 100644
--- a/pkgs/tools/text/ripgrep/default.nix
+++ b/pkgs/tools/text/ripgrep/default.nix
@@ -41,7 +41,8 @@ rustPlatform.buildRustPackage rec {
   installCheckPhase = ''
     file="$(mktemp)"
     echo "abc\nbcd\ncde" > "$file"
-    $out/bin/rg -N 'bcd' "$file" && $out/bin/rg -N 'cd' "$file"
+    $out/bin/rg -N 'bcd' "$file"
+    $out/bin/rg -N 'cd' "$file"
   '';
 
   meta = with lib; {
