From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Fri, 04 Mar 2022 12:22:10 +0000
Message-ID: <162762.patch.14ef3003e3d0@nixpkgs.nixlore.dev>
In-Reply-To: <162762@nixpkgs.nixlore.dev>
References: <162762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162762/commits/14ef3003e3d0df777d4931492af6bca4108d8be3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/desktop-notifier/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/desktop-notifier/default.nix b/pkgs/development/python-modules/desktop-notifier/default.nix
index 05afd119d7d6..e0463a6c30c8 100644
--- a/pkgs/development/python-modules/desktop-notifier/default.nix
+++ b/pkgs/development/python-modules/desktop-notifier/default.nix
@@ -11,6 +11,7 @@
 buildPythonPackage rec {
   pname = "desktop-notifier";
   version = "3.3.5";
+  format = "pyproject";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
@@ -28,8 +29,6 @@ buildPythonPackage rec {
     dbus-next
   ];
 
-  format = "pyproject";
-
   # no tests available, do the imports check instead
   doCheck = false;
   pythonImportsCheck = [ "desktop_notifier" ];
