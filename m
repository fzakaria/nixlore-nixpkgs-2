From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.psrpcore: disable failing tests on Python 3.11
Date: Tue, 28 Feb 2023 08:09:34 +0000
Message-ID: <218759.patch.f3a39f218ae3@nixpkgs.nixlore.dev>
In-Reply-To: <218759@nixpkgs.nixlore.dev>
References: <218759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218759/commits/f3a39f218ae33cbebb6f26601bc083f8e1e22ee4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psrpcore/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/psrpcore/default.nix b/pkgs/development/python-modules/psrpcore/default.nix
index 131d49f4ac93..fc0517f0df84 100644
--- a/pkgs/development/python-modules/psrpcore/default.nix
+++ b/pkgs/development/python-modules/psrpcore/default.nix
@@ -3,6 +3,7 @@
 , cryptography
 , fetchFromGitHub
 , pytestCheckHook
+, pythonAtLeast
 , pythonOlder
 , xmldiff
 }:
@@ -30,11 +31,17 @@ buildPythonPackage rec {
     xmldiff
   ];
 
-
   pythonImportsCheck = [
     "psrpcore"
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.11") [
+    # https://github.com/jborean93/psrpcore/issues/22
+    "test_remote_stream_options"
+    "test_ps_flags"
+  ];
+
+
   meta = with lib; {
     description = "Library for the PowerShell Remoting Protocol (PSRP)";
     homepage = "https://github.com/jborean93/psrpcore";
