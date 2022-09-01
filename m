From: "Mostly Void" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Thu, 01 Sep 2022 15:33:21 +0000
Message-ID: <189295.patch.1da9c6cae96c@nixpkgs.nixlore.dev>
In-Reply-To: <189295@nixpkgs.nixlore.dev>
References: <189295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189295/commits/1da9c6cae96c89cbb0e95f69a9c338cce365c860
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/development/compilers/wren/cli.nix     | 7 ++-----
 pkgs/development/compilers/wren/default.nix | 7 ++-----
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/wren/cli.nix b/pkgs/development/compilers/wren/cli.nix
index a04dd67fc2ef..7a79153564ce 100644
--- a/pkgs/development/compilers/wren/cli.nix
+++ b/pkgs/development/compilers/wren/cli.nix
@@ -25,9 +25,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ python3 ];
 
-  buildPhase = ''
-    make --directory projects/make
-  '';
+  makeFlags = [ "-C projects/make" ];
 
   doCheck = true;
 
@@ -40,8 +38,7 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    mv bin/wren_cli $out/bin/wren
+    install -Dm755 bin/wren_cli $out/bin/wren
   '';
 
   meta = with lib; {
diff --git a/pkgs/development/compilers/wren/default.nix b/pkgs/development/compilers/wren/default.nix
index 7b2c62cd8c0a..82a95c783ccc 100644
--- a/pkgs/development/compilers/wren/default.nix
+++ b/pkgs/development/compilers/wren/default.nix
@@ -19,9 +19,7 @@ stdenv.mkDerivation rec {
     sha256 = "0w8n5lyn3wa1nmdyci0zi249w1qbq725cr1d9xsg067irq17v8k5";
   };
 
-  buildPhase = ''
-    make --directory projects/make
-  '';
+  makeFlags = [ "-C projects/make" ];
 
   doCheck = true;
   checkPhase = ''
@@ -33,8 +31,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/lib
     cp -r lib $out
 
-    mkdir -p $out/bin
-    cp ${cli}/bin/wren $out/bin/wren
+    install -Dm755 ${cli}/bin/wren -t $out/bin
   '';
 
   buildInputs = [ python3 ];
