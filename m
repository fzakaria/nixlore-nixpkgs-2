From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] icnsutil: use python3.interpreter
Date: Sun, 20 Feb 2022 04:47:24 +0000
Message-ID: <161003.patch.172592df33cd@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003/commits/172592df33cd4db7cb90c752ab427ce1a7d51121
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/icnsutil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/icnsutil/default.nix b/pkgs/development/python-modules/icnsutil/default.nix
index 641da36626d6..fd6976374581 100644
--- a/pkgs/development/python-modules/icnsutil/default.nix
+++ b/pkgs/development/python-modules/icnsutil/default.nix
@@ -17,8 +17,8 @@ python3Packages.buildPythonPackage rec {
   doCheck = true;
 
   checkPhase = ''
-    ${python3Packages.python}/bin/python3 tests/test_icnsutil.py
-    ${python3Packages.python}/bin/python3 tests/test_cli.py
+    ${python3.interpreter} tests/test_icnsutil.py
+    ${python3.interpreter} tests/test_cli.py
   '';
 
   meta = {
