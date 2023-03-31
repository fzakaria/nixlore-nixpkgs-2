From: "James Atkins" <code@jamesatkins.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix helix builds
Date: Fri, 31 Mar 2023 11:57:58 +0000
Message-ID: <224062.patch.d661f56a738b@nixpkgs.nixlore.dev>
In-Reply-To: <224062@nixpkgs.nixlore.dev>
References: <224062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224062/commits/d661f56a738b9dc6ceedea47cd4f52dd2a4a61d9
X-GitHub-Login: isti115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/helix/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
index 260cba50cf9f..a68be3c35662 100644
--- a/pkgs/applications/editors/helix/default.nix
+++ b/pkgs/applications/editors/helix/default.nix
@@ -12,7 +12,12 @@ rustPlatform.buildRustPackage rec {
     stripRoot = false;
   };
 
-  cargoSha256 = "sha256-+KnBQA7gYLu2O/5vbY5cdEj9hni0Cn3cWPYswBi4934=";
+  cargoLock = {
+    lockFile = "${src}/Cargo.lock";
+    outputHashes = {
+      "tree-sitter-0.20.9" = "sha256-/PaFaASOT0Z8FpipX5uiRCjnv1kyZtg4B9+TnHA0yTY=";
+    };
+  };
 
   nativeBuildInputs = [ installShellFiles makeWrapper ];
 
