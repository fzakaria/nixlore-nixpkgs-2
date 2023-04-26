From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bundle: unstable-2023-03-17 -> 0.6.0
Date: Wed, 26 Apr 2023 15:08:25 +0000
Message-ID: <228339.patch.5441ad01934d@nixpkgs.nixlore.dev>
In-Reply-To: <228339@nixpkgs.nixlore.dev>
References: <228339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228339/commits/5441ad01934dcf987ecace5089c3d1aa456adb24
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/burtonageo/cargo-bundle/compare/eb9fe1b0880c7c0e929a93edaddcb0a61cd3f0d4...v0.6.0
---
 pkgs/development/tools/rust/cargo-bundle/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-bundle/default.nix b/pkgs/development/tools/rust/cargo-bundle/default.nix
index f29d9aba8294..d804f87f6a36 100644
--- a/pkgs/development/tools/rust/cargo-bundle/default.nix
+++ b/pkgs/development/tools/rust/cargo-bundle/default.nix
@@ -8,19 +8,18 @@
 , wayland
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage rec {
   pname = "cargo-bundle";
-  # the latest stable release fails to build on darwin
-  version = "unstable-2023-03-17";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "burtonageo";
     repo = "cargo-bundle";
-    rev = "eb9fe1b0880c7c0e929a93edaddcb0a61cd3f0d4";
-    hash = "sha256-alO+Q9IK5Hz09+TqHWsbjuokxISKQfQTM6QnLlUNydw=";
+    rev = "v${version}";
+    hash = "sha256-MKr6qLWWrU3thBhKpmH8OxIEKvzb0/cwhyLJlE9B8lA=";
   };
 
-  cargoHash = "sha256-h+QPbwYTJk6dieta/Q+VAhYe8/YH/Nik6gslzUn0YxI=";
+  cargoHash = "sha256-xZewlGRfxndUO43cjiYRw5gQMJgvJ5Iu/RxoQeAOR2k=";
 
   nativeBuildInputs = [
     pkg-config
