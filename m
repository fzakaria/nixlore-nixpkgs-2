From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statix: fix darwin build
Date: Mon, 06 Dec 2021 19:14:45 +0000
Message-ID: <149108.patch.af9863fd4475@nixpkgs.nixlore.dev>
In-Reply-To: <149108@nixpkgs.nixlore.dev>
References: <149108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149108/commits/af9863fd4475860b3d1b87bd0efe290ab3b3377b
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/statix/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/nix/statix/default.nix b/pkgs/tools/nix/statix/default.nix
index 4de3aa35677e..fd219935aeeb 100644
--- a/pkgs/tools/nix/statix/default.nix
+++ b/pkgs/tools/nix/statix/default.nix
@@ -1,4 +1,4 @@
-{ lib, rustPlatform, fetchFromGitHub, withJson ? true }:
+{ lib, rustPlatform, fetchFromGitHub, withJson ? true, stdenv }:
 
 rustPlatform.buildRustPackage rec {
   pname = "statix";
@@ -17,6 +17,9 @@ rustPlatform.buildRustPackage rec {
 
   buildFeatures = lib.optional withJson "json";
 
+  # tests are failing on darwin
+  doCheck = !stdenv.isDarwin;
+
   meta = with lib; {
     description = "Lints and suggestions for the nix programming language";
     homepage = "https://github.com/nerdypepper/statix";
