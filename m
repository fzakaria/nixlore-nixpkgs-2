From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.selenium: fix missing getAttribute.js and isDisplayed.js
Date: Fri, 05 Aug 2022 13:40:29 +0000
Message-ID: <185258.patch.f0cb8e00d6ae@nixpkgs.nixlore.dev>
In-Reply-To: <185258@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258/commits/f0cb8e00d6ae472514d9bbaa423045ca21cf1ce4
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/selenium/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/selenium/default.nix b/pkgs/development/python-modules/selenium/default.nix
index 101135794385..2d446ce9189a 100644
--- a/pkgs/development/python-modules/selenium/default.nix
+++ b/pkgs/development/python-modules/selenium/default.nix
@@ -1,6 +1,7 @@
 { lib
 , fetchFromGitHub
 , buildPythonPackage
+, python
 , geckodriver
 , pytestCheckHook
 , pythonOlder
@@ -31,6 +32,11 @@ buildPythonPackage rec {
     cd py
   '';
 
+  postInstall = ''
+    install -Dm 755 ../rb/lib/selenium/webdriver/atoms/getAttribute.js $out/${python.sitePackages}/selenium/webdriver/remote/getAttribute.js
+    install -Dm 755 ../rb/lib/selenium/webdriver/atoms/isDisplayed.js $out/${python.sitePackages}/selenium/webdriver/remote/isDisplayed.js
+  '';
+
   propagatedBuildInputs = [
     trio
     trio-websocket
