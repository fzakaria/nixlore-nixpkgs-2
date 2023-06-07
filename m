From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Build Cargo.toml with writeTextFile
Date: Wed, 07 Jun 2023 07:20:17 +0000
Message-ID: <236407.patch.c4c0de52ff93@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407/commits/c4c0de52ff935d8fe8cbcb7ddabaef6d951015c0
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/evcxr/withPackages.nix       | 27 ++++++++-----------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/interpreters/evcxr/withPackages.nix b/pkgs/development/interpreters/evcxr/withPackages.nix
index c0a3b0d46479..f196e29c615a 100644
--- a/pkgs/development/interpreters/evcxr/withPackages.nix
+++ b/pkgs/development/interpreters/evcxr/withPackages.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , lib
 , runCommand
+, writeTextFile
 
 , python3
 
@@ -28,23 +29,17 @@ let
     echo "]" >> $out
   '';
 
-  cargoToml = packageNames: runCommand "Cargo.toml" { buildInputs = [cargo]; } ''
-    # Generate Cargo.toml
-    cat <<EOT >> Cargo.toml
-    [package]
-    name = "rust_environment"
-    version = "0.1.0"
-    edition = "2018"
+  cargoToml = packageNames: writeTextFile {
+    name = "Cargo.toml";
+    text = ''
+      [package]
+      name = "rust_environment"
+      version = "0.1.0"
+      edition = "2018"
 
-    [dependencies]
-    EOT
-
-    for name in ${toString packageNames}; do
-      echo "$name = \"*\"" >> Cargo.toml
-    done
-
-    cp Cargo.toml $out
-  '';
+      [dependencies]
+    '' + lib.concatStringsSep "\n" (map (name: ''${name} = "*"'') packageNames);
+  };
 
   cargoNix = packageNames: runCommand "Cargo-nix" { buildInputs = [cargo]; } ''
     cp "${cargoToml packageNames}" Cargo.toml
