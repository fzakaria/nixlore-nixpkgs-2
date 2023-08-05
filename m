From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gql: add Security framework dependency on darwin
Date: Sat, 05 Aug 2023 21:12:59 +0000
Message-ID: <247398.patch.4085de7f9513@nixpkgs.nixlore.dev>
In-Reply-To: <247398@nixpkgs.nixlore.dev>
References: <247398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247398/commits/4085de7f951314bc1d10284de34f45d1444d7534
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gql/default.nix | 6 +++++-
 pkgs/top-level/all-packages.nix                      | 4 +++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/gql/default.nix b/pkgs/applications/version-management/gql/default.nix
index 80cb28a09e5b..3c13d2568ad4 100644
--- a/pkgs/applications/version-management/gql/default.nix
+++ b/pkgs/applications/version-management/gql/default.nix
@@ -1,9 +1,11 @@
-{ lib
+{ stdenv
+, lib
 , rustPlatform
 , fetchFromGitHub
 , pkg-config
 , libgit2
 , zlib
+, Security
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -26,6 +28,8 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     libgit2
     zlib
+  ] ++ lib.optionals stdenv.isDarwin [
+    Security
   ];
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b8602a5b0cb..c2a148011899 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8593,7 +8593,9 @@ with pkgs;
 
   gptfdisk = callPackage ../tools/system/gptfdisk { };
 
-  gql = callPackage ../applications/version-management/gql { };
+  gql = callPackage ../applications/version-management/gql {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   grafterm = callPackage ../tools/misc/grafterm { };
 
