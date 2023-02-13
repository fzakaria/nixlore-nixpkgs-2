From: "Yan" <yanabuarab@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mongoc: mark darwin x86_64 as broken
Date: Mon, 13 Feb 2023 21:34:36 +0000
Message-ID: <216226.patch.8ef4c0860c72@nixpkgs.nixlore.dev>
In-Reply-To: <216226@nixpkgs.nixlore.dev>
References: <216226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216226/commits/8ef4c0860c7259ccdebed57f98fe2aa8b056311a
X-GitHub-Login: tux1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mongoc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/mongoc/default.nix b/pkgs/development/libraries/mongoc/default.nix
index 162744776359..97490748540e 100644
--- a/pkgs/development/libraries/mongoc/default.nix
+++ b/pkgs/development/libraries/mongoc/default.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   meta = with lib; {
+    broken = stdenv.isDarwin && stdenv.isx86_64;
     description = "The official C client library for MongoDB";
     homepage = "http://mongoc.org";
     license = licenses.asl20;
