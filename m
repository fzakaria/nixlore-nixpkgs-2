From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3.pkgs.digi-xbee: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:27 +0000
Message-ID: <150251.patch.9e20a7e03b10@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/9e20a7e03b10a699d0dabaebf6f8115f784752cd
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/digi-xbee/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/digi-xbee/default.nix b/pkgs/development/python-modules/digi-xbee/default.nix
index 025939f2db28..2fc273911181 100644
--- a/pkgs/development/python-modules/digi-xbee/default.nix
+++ b/pkgs/development/python-modules/digi-xbee/default.nix
@@ -1,13 +1,15 @@
-{ buildPythonPackage, fetchPypi, isPy27, pyserial, srp, lib }:
+{ buildPythonPackage, fetchFromGitHub, isPy27, pyserial, srp, lib }:
 
 buildPythonPackage rec {
   pname = "digi-xbee";
   version = "1.4.0";
   disabled = isPy27;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "664737d1aab453ea40b9745f1ee1e88920acff1cce2e07c42e7f5aa64a16e6aa";
+  src = fetchFromGitHub {
+     owner = "digidotcom";
+     repo = "xbee-python";
+     rev = "1.4.0";
+     sha256 = "1c2mavpf31vfjd7plrfw87hcxmhkwf7p5bnazsc3dn5xqjdh3j3f";
   };
 
   propagatedBuildInputs = [ pyserial srp ];
