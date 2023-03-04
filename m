From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python310Packages.dtschema: disable on unsupported Python releases
Date: Sat, 04 Mar 2023 15:13:30 +0000
Message-ID: <219511.patch.7f7b1782842c@nixpkgs.nixlore.dev>
In-Reply-To: <219511@nixpkgs.nixlore.dev>
References: <219511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219511/commits/7f7b1782842ca88c75a0ea3e216ed239c1f3f8ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dtschema/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
index e76f98c08abd..c8a044a54f5c 100644
--- a/pkgs/development/python-modules/dtschema/default.nix
+++ b/pkgs/development/python-modules/dtschema/default.nix
@@ -12,6 +12,9 @@
 buildPythonPackage rec {
   pname = "dtschema";
   version = "2022.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
