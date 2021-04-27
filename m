From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] strace: mpers check always
Date: Tue, 27 Apr 2021 13:38:26 +0000
Message-ID: <120864.patch.0e9eebf3edb8@nixpkgs.nixlore.dev>
In-Reply-To: <120864@nixpkgs.nixlore.dev>
References: <120864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120864/commits/0e9eebf3edb854af53dab001307576106d27c726
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fix pkgsStatic on x86 build where we don't support 32bit yet.

(cherry picked from commit 3364d09e4cefc0b2d680941a4e4271c59d656b9b)
---
 pkgs/development/tools/misc/strace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/strace/default.nix b/pkgs/development/tools/misc/strace/default.nix
index 6b797481799e..877aedc4e497 100644
--- a/pkgs/development/tools/misc/strace/default.nix
+++ b/pkgs/development/tools/misc/strace/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   postPatch = "patchShebangs --host strace-graph";
 
-  configureFlags = stdenv.lib.optional (!stdenv.hostPlatform.isx86) "--enable-mpers=check";
+  configureFlags = [ "--enable-mpers=check" ];
 
   meta = with stdenv.lib; {
     homepage = "https://strace.io/";
