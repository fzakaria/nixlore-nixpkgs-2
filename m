From: "DavidCromp" <davidcrompton1192@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Use lib.optionalString
Date: Thu, 10 Nov 2022 22:39:23 +0000
Message-ID: <200597.patch.edba9bfec6e0@nixpkgs.nixlore.dev>
In-Reply-To: <200597@nixpkgs.nixlore.dev>
References: <200597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200597/commits/edba9bfec6e05c17c912f2fdc6b5d2d9cc0ff627
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Azat Bahawi <azat+github@bahawi.net>
---
 pkgs/development/tools/tic80/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/tic80/default.nix b/pkgs/development/tools/tic80/default.nix
index d97e9e5fcedc..22f3365e2e6d 100644
--- a/pkgs/development/tools/tic80/default.nix
+++ b/pkgs/development/tools/tic80/default.nix
@@ -34,10 +34,9 @@ stdenv.mkDerivation rec {
     OpenGL
   ];
 
-  postInstall =
-    if stdenv.isDarwin then ''
-      cp -r bin $out/
-    '' else "";
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    cp -r bin $out
+  '';
 
   src = fetchFromGitHub {
     owner = "nesbox";
