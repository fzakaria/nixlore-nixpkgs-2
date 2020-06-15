From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] pythonPackages.txaio: disabled python2
Date: Mon, 15 Jun 2020 06:32:18 +0000
Message-ID: <90447.patch.7670a03a6394@nixpkgs.nixlore.dev>
In-Reply-To: <90447@nixpkgs.nixlore.dev>
References: <90447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90447/commits/7670a03a6394037e1a49932ee1376d5c8ddd196d
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Processing ./txaio-20.4.1-py2.py3-none-any.whl
  ERROR: Package 'txaio' requires a different Python: 2.7.18 not in '>=3.5'
---
 pkgs/development/python-modules/txaio/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/txaio/default.nix b/pkgs/development/python-modules/txaio/default.nix
index efadddade1e1..7e87a2d59ea4 100644
--- a/pkgs/development/python-modules/txaio/default.nix
+++ b/pkgs/development/python-modules/txaio/default.nix
@@ -1,8 +1,9 @@
-{ stdenv, buildPythonPackage, fetchPypi, pytest, mock, six, twisted,isPy37 }:
+{ stdenv, buildPythonPackage, fetchPypi, pytest, mock, six, twisted, isPy37, isPy27 }:
 
 buildPythonPackage rec {
   pname = "txaio";
   version = "20.4.1";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
