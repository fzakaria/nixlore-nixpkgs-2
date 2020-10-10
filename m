From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclone-scheme: enable parallel build
Date: Sat, 10 Oct 2020 09:59:40 +0000
Message-ID: <100139.patch.7d04bd6da12f@nixpkgs.nixlore.dev>
In-Reply-To: <100139@nixpkgs.nixlore.dev>
References: <100139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100139/commits/7d04bd6da12f2818a180345a070fe9ab310ee537
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cyclone/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/cyclone/default.nix b/pkgs/development/interpreters/cyclone/default.nix
index 5111cbeb2e3b..60a5fd9e65f6 100644
--- a/pkgs/development/interpreters/cyclone/default.nix
+++ b/pkgs/development/interpreters/cyclone/default.nix
@@ -13,6 +13,8 @@ let
       sha256 = "0bb3a7x7vzmdyhm4nilm8bcn4q50pwqryggnxz21n16v6xakwjmr";
     };
 
+    enableParallelBuilding = true;
+
     nativeBuildInputs = stdenv.lib.optionals stdenv.isDarwin [ darwin.cctools ];
 
     buildInputs = [ libck ];
@@ -31,6 +33,8 @@ stdenv.mkDerivation {
     sha256 = "1vb4yaprs2bwbxmxx2zkqvysxx8r9qww2q1nqkz8yps3ji715jw7";
   };
 
+  enableParallelBuilding = true;
+
   nativeBuildInputs = [ bootstrap ]
     ++ stdenv.lib.optionals stdenv.isDarwin [ darwin.cctools ];
 
