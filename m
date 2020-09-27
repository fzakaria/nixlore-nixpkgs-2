From: "Niclas Thall" <niclas.thall@zenuity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybase64: Upgrade to python 3
Date: Sun, 27 Sep 2020 11:53:10 +0000
Message-ID: <98939.patch.486174da1115@nixpkgs.nixlore.dev>
In-Reply-To: <98939@nixpkgs.nixlore.dev>
References: <98939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98939/commits/486174da1115f44ef48459db352e7e2216114a61
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 2 ist supported.

ZHF: #97479
https://hydra.nixos.org/build/127647482
---
 pkgs/development/python-modules/pybase64/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pybase64/default.nix b/pkgs/development/python-modules/pybase64/default.nix
index 6a141484bb4b..d52a1f67d214 100644
--- a/pkgs/development/python-modules/pybase64/default.nix
+++ b/pkgs/development/python-modules/pybase64/default.nix
@@ -1,9 +1,11 @@
-{ buildPythonPackage, stdenv, fetchPypi, six, pytest }:
+{ buildPythonPackage, isPy3k, stdenv, fetchPypi, six, pytest }:
 
 buildPythonPackage rec {
   pname = "pybase64";
   version = "1.0.1";
 
+  disabled = !isPy3k;
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "6ced40531bffc81bafc790d5c0d2f752e281b3b00fd6ff4e79385c625e5dbab1";
