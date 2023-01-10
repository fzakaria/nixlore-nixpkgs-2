From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] selene: 0.23.1 -> 0.24.0
Date: Tue, 10 Jan 2023 16:35:53 +0000
Message-ID: <210065.patch.87b499adc0ed@nixpkgs.nixlore.dev>
In-Reply-To: <210065@nixpkgs.nixlore.dev>
References: <210065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210065/commits/87b499adc0ed2ce9a79e2085d87202cb66420983
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kampfkarren/selene/compare/0.23.1...0.24.0

Changelog: https://github.com/kampfkarren/selene/blob/0.24.0/CHANGELOG.md
---
 pkgs/development/tools/selene/default.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/tools/selene/default.nix b/pkgs/development/tools/selene/default.nix
index 5ca33613c96d..238bf9938425 100644
--- a/pkgs/development/tools/selene/default.nix
+++ b/pkgs/development/tools/selene/default.nix
@@ -1,7 +1,6 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
-, fetchpatch
 , robloxSupport ? true
 , pkg-config
 , openssl
@@ -11,26 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "selene";
-  version = "0.23.1";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "kampfkarren";
     repo = pname;
     rev = version;
-    sha256 = "sha256-gD49OzhpO059wawA+PJc8SIYQ23965LF21zqIfj62Y4=";
+    sha256 = "sha256-tw9OLdXhqxgqROub0P/+nd4LQGNw3QDxlCyyf8ogRQM=";
   };
 
-  cargoSha256 = "sha256-oekqM/Jvh0z6O6iJhSi7Ph5gsF5Fssr5ItKpmyozhPk=";
-
-  patches = [
-    # fix broken test
-    # https://github.com/kampfkarren/selene/pull/471
-    (fetchpatch {
-      name = "fix-test-roblox-incorrect-roact-usage.patch";
-      url = "https://github.com/kampfkarren/selene/commit/f4abf9f3fb639b372fe4ac47449f8a1e455c28a5.patch";
-      sha256 = "sha256-nk7HGygXXu91cqiRZBA/sLBlaJLkNg90C2NX8Kr1WGA=";
-    })
-  ];
+  cargoSha256 = "sha256-5/xAX8BhB81cB7x2Pe/MKCV0Fi76ZcO6XHFQxTVIuLA=";
 
   nativeBuildInputs = lib.optionals robloxSupport [
     pkg-config
@@ -38,7 +27,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optionals robloxSupport [
     openssl
-  ] ++ lib.optional (robloxSupport && stdenv.isDarwin) [
+  ] ++ lib.optionals (robloxSupport && stdenv.isDarwin) [
     darwin.apple_sdk.frameworks.Security
   ];
 
