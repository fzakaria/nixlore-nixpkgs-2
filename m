From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.tempest: disable on unsupported Python releases
Date: Sun, 12 Feb 2023 14:09:13 +0000
Message-ID: <215993.patch.831373f3db65@nixpkgs.nixlore.dev>
In-Reply-To: <215993@nixpkgs.nixlore.dev>
References: <215993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215993/commits/831373f3db65d1a26d899e7805fa02e4442db592
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tempest/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
index 4d4cf5996955..d0cc87812cdb 100644
--- a/pkgs/development/python-modules/tempest/default.nix
+++ b/pkgs/development/python-modules/tempest/default.nix
@@ -18,6 +18,7 @@
 , pbr
 , prettytable
 , python
+, pythonOlder
 , pyyaml
 , stestr
 , stevedore
@@ -29,6 +30,9 @@
 buildPythonPackage rec {
   pname = "tempest";
   version = "33.0.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
