From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python310Packages.node-semver: disable on unsupported Python releases
Date: Fri, 24 Feb 2023 17:09:04 +0000
Message-ID: <218048.patch.3b8b43624435@nixpkgs.nixlore.dev>
In-Reply-To: <218048@nixpkgs.nixlore.dev>
References: <218048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218048/commits/3b8b436244358311010e71d89d5a32afdb9101fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/node-semver/default.nix           | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/node-semver/default.nix b/pkgs/development/python-modules/node-semver/default.nix
index 6b53d04f199b..0df5f9c462cd 100644
--- a/pkgs/development/python-modules/node-semver/default.nix
+++ b/pkgs/development/python-modules/node-semver/default.nix
@@ -1,8 +1,16 @@
-{ lib, fetchPypi, buildPythonPackage, pytest }:
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pytestCheckHook
+, pythonOlder
+}:
 
 buildPythonPackage rec {
-  version = "0.9.0";
   pname = "node-semver";
+  version = "0.9.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   nativeCheckInputs = [ pytest ];
 
