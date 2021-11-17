From: "Hollow Man" <hollowman@hollowman.ml>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ibus-theme-tools: Fix according to review @SuperSandro2000
Date: Wed, 17 Nov 2021 08:58:36 +0000
Message-ID: <146361.patch.f77e5fd2d386@nixpkgs.nixlore.dev>
In-Reply-To: <146361@nixpkgs.nixlore.dev>
References: <146361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146361/commits/f77e5fd2d38628f140f295c2596a96f210deee1e
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Hollow Man <hollowman@hollowman.ml>
---
 pkgs/tools/misc/ibus-theme-tools/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ibus-theme-tools/default.nix b/pkgs/tools/misc/ibus-theme-tools/default.nix
index 3488ae92485d..ee8a8719d139 100644
--- a/pkgs/tools/misc/ibus-theme-tools/default.nix
+++ b/pkgs/tools/misc/ibus-theme-tools/default.nix
@@ -3,7 +3,6 @@
 python3Packages.buildPythonApplication rec {
   pname = "ibus-theme-tools";
   version = "4.2.0";
-  disabled = python3Packages.pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "openSUSE";
@@ -12,13 +11,15 @@ python3Packages.buildPythonApplication rec {
     sha256 = "0i8vwnikwd1bfpv4xlgzc51gn6s18q58nqhvcdiyjzcmy3z344c2";
   };
 
-  BuildInputs = [ gettext ];
+  buildInputs = [ gettext ];
 
   propagatedBuildInputs = with python3Packages; [ tinycss2 pygobject3 ];
 
   # No test.
   doCheck = false;
 
+  pythonImportsCheck = [ "ibus_theme_tools" ];
+
   meta = with lib; {
     description = "Generate the IBus GTK or GNOME Shell theme from existing themes";
     license = licenses.gpl3Plus;
