From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] python310Packages.napari-console: disable on unsupported Python releases
Date: Fri, 24 Feb 2023 20:33:28 +0000
Message-ID: <218077.patch.b8907ac527ae@nixpkgs.nixlore.dev>
In-Reply-To: <218077@nixpkgs.nixlore.dev>
References: <218077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218077/commits/b8907ac527aeb2f8abb5d4ff25c642489f594cc9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napari-console/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/napari-console/default.nix b/pkgs/development/python-modules/napari-console/default.nix
index 8d864153e7aa..59fcd9c36e99 100644
--- a/pkgs/development/python-modules/napari-console/default.nix
+++ b/pkgs/development/python-modules/napari-console/default.nix
@@ -7,6 +7,7 @@
 , napari-plugin-engine
 , pytest
 , pytestCheckHook
+, pythonOlder
 , qtconsole
 , setuptools-scm
 }:
@@ -14,6 +15,9 @@
 buildPythonPackage rec {
   pname = "napari-console";
   version = "0.0.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "napari";
