From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wizer: 1.6.0 -> 3.0.1
Date: Tue, 30 May 2023 18:09:11 +0000
Message-ID: <235042.patch.cbea42d369ba@nixpkgs.nixlore.dev>
In-Reply-To: <235042@nixpkgs.nixlore.dev>
References: <235042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235042/commits/cbea42d369bae323ed9fc050b294aa69c7a22dbe
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wizer/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/wizer/default.nix b/pkgs/development/tools/wizer/default.nix
index 5f84e1e01ff0..8ee10153e104 100644
--- a/pkgs/development/tools/wizer/default.nix
+++ b/pkgs/development/tools/wizer/default.nix
@@ -8,19 +8,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wizer";
-  version = "1.6.0";
+  version = "3.0.1";
 
   # the crate does not contain files which are necessary for the tests
   # see https://github.com/bytecodealliance/wizer/commit/3a95e27ce42f1fdaef07b52988e4699eaa221e04
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wizer";
-    # see https://github.com/bytecodealliance/wizer/pull/62
-    rev = "e74c6e59562c4b7edcda506674db8aead878a893";
-    sha256 = "sha256-bVxjcb231Ygz+z+8D1U2YQqEdIKsostxISgYt2KecXc=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/4VkGvXlWU1jZztBCWCsJDQXTV8krIHaoyqmoXwjGIM=";
   };
 
-  cargoSha256 = "sha256-S9h47aGG5UhwNoOnUHFrtEyByg8iCMC88Cspb/6tb8c=";
+  cargoHash = "sha256-M0EhyZH2maZCr4tWDo9ppKBM3CXEfwjUfnVksqVWKgU=";
 
   cargoBuildFlags = [ "--bin" pname ];
 
