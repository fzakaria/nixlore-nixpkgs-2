From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wordgrinder: Remove unecessary flags
Date: Wed, 16 Sep 2020 00:50:14 +0000
Message-ID: <98078.patch.c421794d4e2f@nixpkgs.nixlore.dev>
In-Reply-To: <98078@nixpkgs.nixlore.dev>
References: <98078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98078/commits/c421794d4e2f7da3f5f086505b29cb54669c5767
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They don't correspond to any variables (anymore) in the `Makefile`:
https://github.com/davidgiven/wordgrinder/blob/0.7.2/Makefile

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 pkgs/applications/office/wordgrinder/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/office/wordgrinder/default.nix b/pkgs/applications/office/wordgrinder/default.nix
index c2ccbabe2f16..f362761eddf1 100644
--- a/pkgs/applications/office/wordgrinder/default.nix
+++ b/pkgs/applications/office/wordgrinder/default.nix
@@ -14,8 +14,6 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "PREFIX=$(out)"
-    "LUA_INCLUDE=${lua52Packages.lua}/include"
-    "LUA_LIB=${lua52Packages.lua}/lib/liblua.so"
   ];
 
   preBuild = stdenv.lib.optionalString stdenv.isLinux ''
