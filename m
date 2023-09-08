From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-make: 0.36.13 -> 0.37.0
Date: Fri, 08 Sep 2023 14:11:32 +0000
Message-ID: <254045.patch.f4e90e518149@nixpkgs.nixlore.dev>
In-Reply-To: <254045@nixpkgs.nixlore.dev>
References: <254045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254045/commits/f4e90e518149e07c2749c1ab9450f837f53c68dc
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sagiegurari/cargo-make/compare/0.36.13...0.37.0

Changelog: https://github.com/sagiegurari/cargo-make/blob/0.37.0/CHANGELOG.md
---
 pkgs/development/tools/rust/cargo-make/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-make/default.nix b/pkgs/development/tools/rust/cargo-make/default.nix
index 2677eff21a10..ca56a30d814a 100644
--- a/pkgs/development/tools/rust/cargo-make/default.nix
+++ b/pkgs/development/tools/rust/cargo-make/default.nix
@@ -1,6 +1,6 @@
 { lib
 , rustPlatform
-, fetchCrate
+, fetchFromGitHub
 , pkg-config
 , bzip2
 , openssl
@@ -10,14 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-make";
-  version = "0.36.13";
+  version = "0.37.0";
 
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-9EnVO2CJY5y01mxSWphbuTVnckgUr6L8GrFy1nQcqT8=";
+  src = fetchFromGitHub {
+    owner = "sagiegurari";
+    repo = "cargo-make";
+    rev = version;
+    hash = "sha256-gc/0mlhQdE9tnCpDQ2vSWX4WcqnPxRjmL6YPtYGEn5E=";
   };
 
-  cargoHash = "sha256-K6D5e9inuB1y3VcEW73ikrkTcewnZyW7kdHSDkWxC3w=";
+  cargoHash = "sha256-ut9s+kMATtmOfyIp+TwmdQtlObiZexWbh1p1tcCpYGo=";
 
   nativeBuildInputs = [ pkg-config ];
 
