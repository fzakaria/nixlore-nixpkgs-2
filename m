From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clucene_core: Make multi output
Date: Fri, 04 Dec 2020 13:03:03 +0000
Message-ID: <105875.patch.77399908428d@nixpkgs.nixlore.dev>
In-Reply-To: <105875@nixpkgs.nixlore.dev>
References: <105875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105875/commits/77399908428d9d29e0e32de9370de22469333676
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes header files from the run time closure of any dependants.
---
 pkgs/development/libraries/clucene-core/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/clucene-core/default.nix b/pkgs/development/libraries/clucene-core/default.nix
index 20b0a3b547ca..d1bbe586b2dd 100644
--- a/pkgs/development/libraries/clucene-core/default.nix
+++ b/pkgs/development/libraries/clucene-core/default.nix
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "202ee45af747f18642ae0a088d7c4553521714a511a1a9ec99b8144cf9928317";
   };
 
+  outputs = [ "out" "dev" ];
+
   patches = [ ./gcc6.patch ];
 
   meta = with lib; {
