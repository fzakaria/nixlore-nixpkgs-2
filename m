From: "Hollow Man" <hollowman@hollowman.ml>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ibus-theme-tools: Fix mistakes
Date: Wed, 17 Nov 2021 08:58:35 +0000
Message-ID: <146361.patch.465e751135f6@nixpkgs.nixlore.dev>
In-Reply-To: <146361@nixpkgs.nixlore.dev>
References: <146361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146361/commits/465e751135f612096bfe8819df8d917a5a5d6be7
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hollow Man <hollowman@hollowman.ml>
---
 pkgs/tools/misc/ibus-theme-tools/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ibus-theme-tools/default.nix b/pkgs/tools/misc/ibus-theme-tools/default.nix
index b9b7d32b8741..3488ae92485d 100644
--- a/pkgs/tools/misc/ibus-theme-tools/default.nix
+++ b/pkgs/tools/misc/ibus-theme-tools/default.nix
@@ -1,6 +1,6 @@
 { lib, python3Packages, fetchFromGitHub, gettext }:
 
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonApplication rec {
   pname = "ibus-theme-tools";
   version = "4.2.0";
   disabled = python3Packages.pythonOlder "3.6";
@@ -12,7 +12,9 @@ python3Packages.buildPythonPackage rec {
     sha256 = "0i8vwnikwd1bfpv4xlgzc51gn6s18q58nqhvcdiyjzcmy3z344c2";
   };
 
-  propagatedBuildInputs = [ python3Packages.tinycss2 python3Packages.pygobject3 gettext ];
+  BuildInputs = [ gettext ];
+
+  propagatedBuildInputs = with python3Packages; [ tinycss2 pygobject3 ];
 
   # No test.
   doCheck = false;
