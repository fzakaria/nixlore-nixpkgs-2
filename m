From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.black: disable another test on aarch64-linux
Date: Fri, 11 Aug 2023 18:32:54 +0000
Message-ID: <248568.patch.d8a6c40e882e@nixpkgs.nixlore.dev>
In-Reply-To: <248568@nixpkgs.nixlore.dev>
References: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568/commits/d8a6c40e882ef781afdec47ea6ddafbf07afcde4
X-GitHub-Login: arunabh98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically the same as commit 3fcf9f18ddf.
https://hydra.nixos.org/build/179644263
---
 pkgs/development/python-modules/black/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index dd0a4662ce7c..f47c8849cfc1 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -61,8 +61,9 @@ buildPythonPackage rec {
     "test_bpo_2142_workaround"
     "test_skip_magic_trailing_comma"
   ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
-    # exceeds max open files on hydra builders
+    # they exceed max open files on hydra builders
     "test_blackd_supported_version"
+    "test_cors_headers_present"
   ];
 
   propagatedBuildInputs = [
