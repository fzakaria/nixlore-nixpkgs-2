From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyfxa: fix fxa-client
Date: Tue, 07 Jun 2022 20:30:55 +0000
Message-ID: <176797.patch.7c8250608526@nixpkgs.nixlore.dev>
In-Reply-To: <176797@nixpkgs.nixlore.dev>
References: <176797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176797/commits/7c82506085269926301086ff96cb4184e0e52da4
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fxa-client imports pkg_resources, so it requires setuptools to run.
---
 pkgs/development/python-modules/pyfxa/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyfxa/default.nix b/pkgs/development/python-modules/pyfxa/default.nix
index eb5403c2b968..b7b1e61e8877 100644
--- a/pkgs/development/python-modules/pyfxa/default.nix
+++ b/pkgs/development/python-modules/pyfxa/default.nix
@@ -1,6 +1,6 @@
 { lib, buildPythonPackage, fetchPypi
 , requests, cryptography, pybrowserid, hawkauthlib, six
-, grequests, mock, responses, pytest, pyjwt }:
+, grequests, mock, responses, pytest, pyjwt, setuptools }:
 
 buildPythonPackage rec {
   pname = "PyFxA";
@@ -18,6 +18,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     pyjwt requests cryptography pybrowserid hawkauthlib six
+    setuptools # imports pkg_resources
   ];
 
   checkInputs = [
