From: "Niclas Thall" <niclas.thall@zenuity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybase64: Upgrade to python 3
Date: Thu, 01 Oct 2020 05:28:08 +0000
Message-ID: <99230.patch.b0151ad73ca2@nixpkgs.nixlore.dev>
In-Reply-To: <99230@nixpkgs.nixlore.dev>
References: <99230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99230/commits/b0151ad73ca2f046c65eb18193d6081ba20c389f
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 2 ist supported.

ZHF: #97479
https://hydra.nixos.org/build/127647482
(cherry picked from commit 486174da1115f44ef48459db352e7e2216114a61)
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
