From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311: revert asyncio changes done in 3.11.1
Date: Thu, 08 Dec 2022 00:04:57 +0000
Message-ID: <205068.patch.bfee11f41c2c@nixpkgs.nixlore.dev>
In-Reply-To: <205068@nixpkgs.nixlore.dev>
References: <205068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205068/commits/bfee11f41c2c886981e1ad4061f5b9c951953d98
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost same as in the parent commit.

(cherry picked from commit 1a5af953677c61b4724b2d3843f4650c00688fd8)
---
 pkgs/development/interpreters/python/cpython/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 48f6b2354c7b..506a753877a1 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -203,6 +203,15 @@ in with passthru; stdenv.mkDerivation {
   patches = optionals (version == "3.10.9") [
     # https://github.com/python/cpython/issues/100160
     ./3.10/asyncio-deprecation.patch
+  ] ++ optionals (version == "3.11.1") [
+    # https://github.com/python/cpython/issues/100160
+    (fetchpatch {
+      name = "asyncio-deprecation-3.11.patch";
+      url = "https://github.com/python/cpython/commit/3fae04b10e2655a20a3aadb5e0d63e87206d0c67.diff";
+      revert = true;
+      excludes = [ "Misc/NEWS.d/*" ];
+      sha256 = "sha256-PmkXf2D9trtW1gXZilRIWgdg2Y47JfELq1z4DuG3wJY=";
+    })
   ] ++ [
     # Disable the use of ldconfig in ctypes.util.find_library (since
     # ldconfig doesn't work on NixOS), and don't use
