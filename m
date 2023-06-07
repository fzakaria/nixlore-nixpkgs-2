From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Improve cargoHome derivation and add as passthru
Date: Wed, 07 Jun 2023 07:20:19 +0000
Message-ID: <236407.patch.911008f13b21@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407/commits/911008f13b21870e52dbead3dfbc2d5d48e3fc20
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/evcxr/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
index 0760a69a0c62..c400602da487 100644
--- a/pkgs/development/interpreters/evcxr/default.nix
+++ b/pkgs/development/interpreters/evcxr/default.nix
@@ -21,14 +21,13 @@ let
   };
 
   cargoHome = packageNames: runCommand "cargo-home" {} ''
-    mkdir -p $out/index_base
-    ln -s ${withPackages.cratesIndex} $out/index_base/index
-
     mkdir -p $out
-
     cp "${withPackages.cargoNix packageNames}"/Cargo.toml $out
     cp "${withPackages.cargoNix packageNames}"/Cargo.lock $out
 
+    mkdir -p $out/src
+    touch $out/src/lib.rs
+
     cat <<EOT >> $out/config.toml
     [source.crates-io]
     replace-with = "vendored-sources"
@@ -54,6 +53,10 @@ evcxr.overrideAttrs (oldAttrs: {
           "--set" "CARGO_HOME" "${cargoHome packageNames}"
           "--prefix" "PATH" ":" "${lib.makeBinPath [rustc cargo]}"
         ];
+
+        passthru = {
+          cargoHome = cargoHome packageNames;
+        };
       } ''
         mkdir -p $out/bin
         makeWrapper ${evcxr}/bin/evcxr $out/bin/evcxr $makeWrapperArgs
