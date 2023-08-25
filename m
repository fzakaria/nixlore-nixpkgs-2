From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python311Packages.logbook: add pythonImportsCheck
Date: Fri, 25 Aug 2023 12:08:11 +0000
Message-ID: <251354.patch.d2ebe5752479@nixpkgs.nixlore.dev>
In-Reply-To: <251354@nixpkgs.nixlore.dev>
References: <251354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251354/commits/d2ebe5752479f84e54af453231af89baaff0add6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/logbook/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/logbook/default.nix b/pkgs/development/python-modules/logbook/default.nix
index 757db7f562c7f..5fc43a8801f0a 100644
--- a/pkgs/development/python-modules/logbook/default.nix
+++ b/pkgs/development/python-modules/logbook/default.nix
@@ -35,6 +35,10 @@ buildPythonPackage rec {
   # Some of the tests use localhost networking.
   __darwinAllowLocalNetworking = true;
 
+  pythonImportsCheck = [
+    "logbook"
+  ];
+
   meta = with lib; {
     description = "A logging replacement for Python";
     homepage = "https://logbook.readthedocs.io/";
