From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.black: disable another test on aarch64-linux
Date: Thu, 09 Jun 2022 06:33:19 +0000
Message-ID: <176992.patch.0ce449519ca7@nixpkgs.nixlore.dev>
In-Reply-To: <176992@nixpkgs.nixlore.dev>
References: <176992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176992/commits/0ce449519ca7b2ec54833e6dac9d758361c7accc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically the same as commit 3fcf9f18ddf.
https://hydra.nixos.org/build/179644263

(cherry picked from commit f954e8acd71b179652976008ff5c10cfd8bbc333)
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
