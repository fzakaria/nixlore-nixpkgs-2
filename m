From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyisy: add changelog to meta
Date: Thu, 29 Dec 2022 10:48:38 +0000
Message-ID: <208217.patch.253b18cfda83@nixpkgs.nixlore.dev>
In-Reply-To: <208217@nixpkgs.nixlore.dev>
References: <208217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208217/commits/253b18cfda8372a59018af0694fa245a7d669fd7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyisy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyisy/default.nix b/pkgs/development/python-modules/pyisy/default.nix
index 26dab5b1c77b..de4373dff41f 100644
--- a/pkgs/development/python-modules/pyisy/default.nix
+++ b/pkgs/development/python-modules/pyisy/default.nix
@@ -4,11 +4,15 @@
 , requests
 , python-dateutil
 , aiohttp
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pyisy";
   version = "3.0.9";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "automicus";
@@ -37,6 +41,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python module to talk to ISY994 from UDI";
     homepage = "https://github.com/automicus/PyISY";
+    changelog = "https://github.com/automicus/PyISY/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ dotlambda ];
   };
