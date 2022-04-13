From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.simple-salesforce: disable on older Python releases
Date: Wed, 13 Apr 2022 09:12:43 +0000
Message-ID: <168460.patch.ea829965ada3@nixpkgs.nixlore.dev>
In-Reply-To: <168460@nixpkgs.nixlore.dev>
References: <168460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168460/commits/ea829965ada3ffba868b7ce3177c1edef7bf1d43
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simple-salesforce/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/simple-salesforce/default.nix b/pkgs/development/python-modules/simple-salesforce/default.nix
index 01906b9a7411..e9c054bdd4ec 100644
--- a/pkgs/development/python-modules/simple-salesforce/default.nix
+++ b/pkgs/development/python-modules/simple-salesforce/default.nix
@@ -4,6 +4,7 @@
 , authlib
 , requests
 , nose
+, pythonOlder
 , pytz
 , responses
 , zeep
@@ -12,6 +13,9 @@
 buildPythonPackage rec {
   pname = "simple-salesforce";
   version = "1.11.6";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = pname;
