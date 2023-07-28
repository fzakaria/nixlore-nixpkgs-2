From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchfirefoxaddon: fix passing md5 to fetchurl
Date: Fri, 28 Jul 2023 20:22:46 +0000
Message-ID: <245951.patch.ffabc8c65820@nixpkgs.nixlore.dev>
In-Reply-To: <245951@nixpkgs.nixlore.dev>
References: <245951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245951/commits/ffabc8c65820ff71f4de8b4e4ecd09a94c38100f
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken in 6f30e0a9062685bd7aa3b9cf025b31f32af0463f.

See https://github.com/NixOS/nixpkgs/issues/245949.
---
 pkgs/build-support/fetchfirefoxaddon/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchfirefoxaddon/default.nix b/pkgs/build-support/fetchfirefoxaddon/default.nix
index 41eaa550ea27..e07a6a1a79dd 100644
--- a/pkgs/build-support/fetchfirefoxaddon/default.nix
+++ b/pkgs/build-support/fetchfirefoxaddon/default.nix
@@ -9,7 +9,6 @@
 
 { name
 , url ? null
-, md5 ? ""
 , sha1 ? ""
 , sha256 ? ""
 , sha512 ? ""
@@ -23,7 +22,7 @@ let
   source = if url == null then src else
   fetchurl {
     url = url;
-    inherit md5 sha1 sha256 sha512 hash;
+    inherit sha1 sha256 sha512 hash;
   };
 in
 stdenv.mkDerivation {
