From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orjail: Fix running apps with firejail support enabled
Date: Thu, 28 Apr 2022 10:29:13 +0000
Message-ID: <170763.patch.fe7df46a5594@nixpkgs.nixlore.dev>
In-Reply-To: <170763@nixpkgs.nixlore.dev>
References: <170763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170763/commits/fe7df46a559483aad0921a97e8807b155c4be61f
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/orjail/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/security/orjail/default.nix b/pkgs/tools/security/orjail/default.nix
index adcbf5ae4f9f..b272ad5236da 100644
--- a/pkgs/tools/security/orjail/default.nix
+++ b/pkgs/tools/security/orjail/default.nix
@@ -5,6 +5,7 @@
 , firejail
 , iptables
 , makeWrapper
+, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
@@ -20,6 +21,15 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  patches = [
+    # Resolve full binary path for firejail support
+    # https://github.com/orjail/orjail/pull/90
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/orjail/orjail/pull/90.patch";
+      sha256 = "sha256-1+pyRAD5crW77tN8srZD5mYcJPwNeEmT0YfZy8GqWI8=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs make-helper.bsh
     mkdir bin
