From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.argcomplete: disable on unsupported Python releases
Date: Tue, 14 Mar 2023 07:34:32 +0000
Message-ID: <221123.patch.d9925fdefa3f@nixpkgs.nixlore.dev>
In-Reply-To: <221123@nixpkgs.nixlore.dev>
References: <221123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221123/commits/d9925fdefa3ff6324109cc82464c1c0659490ef5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/argcomplete/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/argcomplete/default.nix b/pkgs/development/python-modules/argcomplete/default.nix
index 260e26d0f38a..9725d8b92bd8 100644
--- a/pkgs/development/python-modules/argcomplete/default.nix
+++ b/pkgs/development/python-modules/argcomplete/default.nix
@@ -2,11 +2,15 @@
 , buildPythonPackage
 , fetchPypi
 , pexpect
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "argcomplete";
   version = "2.1.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
