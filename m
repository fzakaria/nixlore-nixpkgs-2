From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] solc: make linux only
Date: Thu, 04 Mar 2021 01:41:00 +0000
Message-ID: <115034.patch.d727933e391e@nixpkgs.nixlore.dev>
In-Reply-To: <115034@nixpkgs.nixlore.dev>
References: <115034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115034/commits/d727933e391ec90424123dabe46097f8f48dc8cb
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build is already failing.
Don't have hardware iterate
---
 pkgs/development/compilers/solc/0.7.nix     | 2 +-
 pkgs/development/compilers/solc/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/solc/0.7.nix b/pkgs/development/compilers/solc/0.7.nix
index 546697d8efec..99b67b56510d 100644
--- a/pkgs/development/compilers/solc/0.7.nix
+++ b/pkgs/development/compilers/solc/0.7.nix
@@ -71,7 +71,7 @@ gccStdenv.mkDerivation rec {
     description = "Compiler for Ethereum smart contract language Solidity";
     homepage = "https://github.com/ethereum/solidity";
     license = licenses.gpl3;
-    platforms = with platforms; linux ++ darwin;
+    platforms = with platforms; linux; # darwin is currently broken
     maintainers = with maintainers; [ dbrock akru lionello sifmelcara ];
     inherit version;
   };
diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
index 73dfd1b03a57..c8f0c50d8a59 100644
--- a/pkgs/development/compilers/solc/default.nix
+++ b/pkgs/development/compilers/solc/default.nix
@@ -98,7 +98,7 @@ let
       description = "Compiler for Ethereum smart contract language Solidity";
       homepage = "https://github.com/ethereum/solidity";
       license = licenses.gpl3;
-      platforms = with platforms; linux ++ darwin;
+      platforms = with platforms; linux; # darwin is currently broken
       maintainers = with maintainers; [ dbrock akru lionello sifmelcara ];
       inherit version;
     };
