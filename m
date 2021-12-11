From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3.pkgs.bottleneck: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:20 +0000
Message-ID: <150251.patch.bcd3c4c4e449@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/bcd3c4c4e449b34b3952c3a81ee271815cccdd42
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/bottleneck/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bottleneck/default.nix b/pkgs/development/python-modules/bottleneck/default.nix
index f7e7dc7c390c..3c8b4d1f28da 100644
--- a/pkgs/development/python-modules/bottleneck/default.nix
+++ b/pkgs/development/python-modules/bottleneck/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi
+{ lib, buildPythonPackage, fetchFromGitHub
 , nose
 , numpy
 , pytest
@@ -9,9 +9,11 @@ buildPythonPackage rec {
   pname = "Bottleneck";
   version = "1.3.2";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "20179f0b66359792ea283b69aa16366419132f3b6cf3adadc0c48e2e8118e573";
+  src = fetchFromGitHub {
+     owner = "pydata";
+     repo = "bottleneck";
+     rev = "v1.3.2";
+     sha256 = "0avm1j9x4d2xl1kyncmn199fnf3cxbiwldmdqll72xzjwm7p7r1b";
   };
 
   propagatedBuildInputs = [ numpy ];
