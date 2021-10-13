From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] patchutils: fix inter-dependencies by wrapping
Date: Wed, 13 Oct 2021 20:32:27 +0000
Message-ID: <141567.patch.e0add171d07e@nixpkgs.nixlore.dev>
In-Reply-To: <141567@nixpkgs.nixlore.dev>
References: <141567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141567/commits/e0add171d07e8963447c91080f5f4e19265497c1
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/patchutils/generic.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
index 5a4a686519ce..04825cbae382 100644
--- a/pkgs/tools/text/patchutils/generic.nix
+++ b/pkgs/tools/text/patchutils/generic.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, perl
+{ lib, stdenv, fetchurl, perl, makeWrapper
 , version, sha256, patches ? [], extraBuildInputs ? []
 , ...
 }:
@@ -11,9 +11,17 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
+  nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ perl ] ++ extraBuildInputs;
   hardeningDisable = [ "format" ];
 
+  postInstall = ''
+    for bin in $out/bin/{splitdiff,rediff,editdiff,dehtmldiff}; do
+      wrapProgram "$bin" \
+        --prefix PATH : "$out/bin"
+    done
+  '';
+
   doCheck = lib.versionAtLeast version "0.3.4";
 
   preCheck = ''
@@ -21,7 +29,6 @@ stdenv.mkDerivation rec {
     chmod +x scripts/*
   '' + lib.optionalString (lib.versionOlder version "0.4.2") ''
     find tests -type f -name 'run-test' \
-      -exec echo "Patching {}" \; \
       -exec sed -i '{}' -e 's|/bin/echo|echo|g' \;
   '';
 
