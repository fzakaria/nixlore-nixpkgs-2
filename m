From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nc4nix: unstable-2022-11-12 -> unstable-2022-11-13
Date: Sun, 23 Oct 2022 13:27:58 +0000
Message-ID: <197373.patch.c931a3290767@nixpkgs.nixlore.dev>
In-Reply-To: <197373@nixpkgs.nixlore.dev>
References: <197373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197373/commits/c931a329076796d3644a6bc5b7cc41afc7b3381e
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nc4nix/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/nc4nix/default.nix b/pkgs/development/tools/nc4nix/default.nix
index b7d638e0af41..ae91e40d5860 100644
--- a/pkgs/development/tools/nc4nix/default.nix
+++ b/pkgs/development/tools/nc4nix/default.nix
@@ -1,22 +1,34 @@
 { lib
 , buildGoModule
 , fetchFromGitLab
+, nix
+, makeWrapper
 }:
 
 buildGoModule rec {
   pname = "nc4nix";
-  version = "unstable-2022-11-12";
+  version = "unstable-2022-11-13";
 
   src = fetchFromGitLab {
     domain = "git.project-insanity.org";
     owner = "onny";
     repo = "nc4nix";
-    rev = "d7f55a42b5ca0d02382349c6ec776eefe6079703";
-    sha256 = "sha256-MfMW2B+udXV/lQPGUBFuAE7jwmy4D1M+CYkCuJ088aM=";
+    rev = "857e789287692e42f3fcaae039d6f323b383543b";
+    sha256 = "sha256-ekuvqTyoaYiNju4yiQLPmxaXaGD4T3Wv9A8CHY1MZOI=";
   };
 
   vendorSha256 = "sha256-uhINWxFny/OY7M2vV3ehFzP90J6Z8cn5IZHWOuEg91M=";
 
+ nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postInstall = ''
+    # Depends on nix-prefetch-url
+    wrapProgram $out/bin/nc4nix \
+      --prefix PATH : ${lib.makeBinPath [ nix ]}
+  '';
+
   meta = with lib; {
     description = "Packaging helper for Nextcloud apps";
     homepage = "https://git.project-insanity.org/onny/nc4nix";
