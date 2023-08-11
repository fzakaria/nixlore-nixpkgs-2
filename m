From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python310Packages.radian: 0.6.5 -> 0.6.6
Date: Fri, 11 Aug 2023 06:03:38 +0000
Message-ID: <248471.patch.48f93c1ec314@nixpkgs.nixlore.dev>
In-Reply-To: <248471@nixpkgs.nixlore.dev>
References: <248471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248471/commits/48f93c1ec314cbeea4df610d0433472d0fd78e47
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/radian/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
index de60c93f9f8a..bbe7cc36f6ea 100644
--- a/pkgs/development/python-modules/radian/default.nix
+++ b/pkgs/development/python-modules/radian/default.nix
@@ -18,17 +18,18 @@
 
 buildPythonPackage rec {
   pname = "radian";
-  version = "0.6.5";
+  version = "0.6.6";
 
   src = fetchFromGitHub {
     owner = "randy3k";
     repo = pname;
     rev = "v${version}";
-    sha256 = "iuD4EkGZ1GwNxR8Gpg9ANe3lMHJYZ/Q/RyuN6vZZWME=";
+    hash = "sha256-zA7R9UIB0hOWev10Y4oySIKeIxTOo0V6Q3Fxe+FeHSU=";
   };
 
   postPatch = ''
     substituteInPlace setup.py --replace '"pytest-runner"' ""
+    substituteInPlace setup.py --replace '0.3.39,<0.4.0' '0.3.39'
   '';
 
   nativeBuildInputs = [
