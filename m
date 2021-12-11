From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3.pkgs.betamax-matchers: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:05 +0000
Message-ID: <150251.patch.fff0e778fa48@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/fff0e778fa480b6abfb1be035ee04b3951d47cf6
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/betamax-matchers/default.nix        | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/betamax-matchers/default.nix b/pkgs/development/python-modules/betamax-matchers/default.nix
index 087329d103e7..6f7ecc6e3745 100644
--- a/pkgs/development/python-modules/betamax-matchers/default.nix
+++ b/pkgs/development/python-modules/betamax-matchers/default.nix
@@ -1,13 +1,15 @@
-{ lib, buildPythonPackage, fetchPypi
+{ lib, buildPythonPackage, fetchFromGitHub
 , betamax, requests-toolbelt }:
 
 buildPythonPackage rec {
   pname = "betamax-matchers";
   version = "0.4.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "07qpwjyq2i2aqhz5iwghnj4pqr2ys5n45v1vmpcfx9r5mhwrsq43";
+  src = fetchFromGitHub {
+     owner = "sigmavirus24";
+     repo = "betamax_matchers";
+     rev = "0.4.0";
+     sha256 = "0lyg3r91hwfvavyi5k6sddcla37igigycfv1mx40c32byqwl6pq5";
   };
 
   buildInputs = [ betamax requests-toolbelt ];
