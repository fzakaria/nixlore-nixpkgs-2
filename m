From: "t-spr" <tspr@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libcs50: init at 11.0.2
Date: Mon, 29 May 2023 14:16:39 +0000
Message-ID: <234804.patch.dc9aa0c84c81@nixpkgs.nixlore.dev>
In-Reply-To: <234804@nixpkgs.nixlore.dev>
References: <234804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234804/commits/dc9aa0c84c812581dd6c5944f232880ed1d69be8
X-GitHub-Login: t-spr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcs50/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
index a1c466c0a826..a5c37ce281e0 100644
--- a/pkgs/development/libraries/libcs50/default.nix
+++ b/pkgs/development/libraries/libcs50/default.nix
@@ -1,13 +1,13 @@
 { lib, stdenv, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libcs50";
   version = "11.0.2";
 
   src = fetchFromGitHub {
     owner = "cs50";
     repo = "libcs50";
-    rev = "v${version}";
+    rev = finalAttrs.version;
     hash = "sha256-A4CEU5wfwykVTDIsKZnQ8co+6RwBGYGZEZxRFzQTKBI=";
   };
 
@@ -23,4 +23,4 @@ stdenv.mkDerivation rec {
     description = "CS50 Library for C";
     license = licenses.gpl3Only;
   };
-}
+})
