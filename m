From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.azure-eventhub: disable on older Python releases
Date: Wed, 11 May 2022 00:33:33 +0000
Message-ID: <172425.patch.0fd6a3a981ff@nixpkgs.nixlore.dev>
In-Reply-To: <172425@nixpkgs.nixlore.dev>
References: <172425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172425/commits/0fd6a3a981ffeb74db42b3fdf35f0f70d819b4cf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-eventhub/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/azure-eventhub/default.nix b/pkgs/development/python-modules/azure-eventhub/default.nix
index c09ff87522a8..175b48dfcb1f 100644
--- a/pkgs/development/python-modules/azure-eventhub/default.nix
+++ b/pkgs/development/python-modules/azure-eventhub/default.nix
@@ -3,11 +3,15 @@
 , fetchPypi
 , azure-core
 , uamqp
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "azure-eventhub";
   version = "5.9.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
