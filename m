From: "Antoine R. Dumont (@ardumont)" <antoine.romain.dumont@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmt: Open option to allow the library to be shared
Date: Tue, 14 Jul 2020 10:15:20 +0000
Message-ID: <93101.patch.beb665dd4ffc@nixpkgs.nixlore.dev>
In-Reply-To: <93101@nixpkgs.nixlore.dev>
References: <93101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93101/commits/beb665dd4ffc0307084c08097bb912fc5d1dc23b
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required by some applications. This keeps the default behavior.
---
 pkgs/development/libraries/fmt/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index be31997e5f92..f40f663343f4 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -1,8 +1,10 @@
-{ stdenv, fetchFromGitHub, fetchpatch, cmake }:
+{ stdenv, fetchFromGitHub, fetchpatch, cmake
+, enableShared ? false }:
 
 stdenv.mkDerivation rec {
   pname = "fmt";
   version = "6.2.1";
+  inherit enableShared;
 
   outputs = [ "out" "dev" ];
 
