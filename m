From: "Antonio Nuno Monteiro" <anmonteiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.yuscii: fix tests on macOS
Date: Wed, 10 Nov 2021 07:16:26 +0000
Message-ID: <145317.patch.c5eef209f23d@nixpkgs.nixlore.dev>
In-Reply-To: <145317@nixpkgs.nixlore.dev>
References: <145317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145317/commits/c5eef209f23d2df34596a81bffaaec5653843c06
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/yuscii/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/yuscii/default.nix b/pkgs/development/ocaml-modules/yuscii/default.nix
index 6e1fbd9a8747..9d7b5d3c4d6b 100644
--- a/pkgs/development/ocaml-modules/yuscii/default.nix
+++ b/pkgs/development/ocaml-modules/yuscii/default.nix
@@ -1,6 +1,7 @@
 { alcotest
 , buildDunePackage
 , fetchzip
+, gcc
 , fmt
 , lib
 , uutf
@@ -18,6 +19,7 @@ buildDunePackage rec {
   useDune2 = true;
 
   checkInputs = [
+    gcc
     alcotest
     fmt
     uutf
