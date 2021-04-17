From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Sat, 17 Apr 2021 19:34:51 +0000
Message-ID: <119742.patch.10e9ac244311@nixpkgs.nixlore.dev>
In-Reply-To: <119742@nixpkgs.nixlore.dev>
References: <119742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119742/commits/10e9ac244311b17eee7902ebbdcfa817b3fe4a73
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/re2/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
index 56703f142346..886037aa576a 100644
--- a/pkgs/development/libraries/re2/default.nix
+++ b/pkgs/development/libraries/re2/default.nix
@@ -1,12 +1,8 @@
 { lib, stdenv, fetchFromGitHub }:
 
-let
-  rev = "2021-04-01";
-in
-
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "re2";
-  version = builtins.replaceStrings [ "-" ] [ "" ] rev;
+  version = "2021-04-01";
 
   src = fetchFromGitHub {
     owner = "google";
