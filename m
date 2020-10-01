From: "Niclas Thall" <niclas.thall@zenuity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.lmtpd: upgrade to Python 3
Date: Thu, 01 Oct 2020 05:22:28 +0000
Message-ID: <99228.patch.3c4551c42b16@nixpkgs.nixlore.dev>
In-Reply-To: <99228@nixpkgs.nixlore.dev>
References: <99228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99228/commits/3c4551c42b1620032bdf1feff021db3d31ae3c18
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 2 support was dropped on
https://github.com/moggers87/lmtpd/commit/3546d4660f8229b3d6375aebf9e56ea88a93cbb0

ZHF: #97479
https://hydra.nixos.org/build/127641301
(cherry picked from commit 109c7f95ca581a3069d24ef0f102501d521c2272)
---
 pkgs/development/python-modules/lmtpd/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lmtpd/default.nix b/pkgs/development/python-modules/lmtpd/default.nix
index e9dd42219eb9..336b799eee2c 100644
--- a/pkgs/development/python-modules/lmtpd/default.nix
+++ b/pkgs/development/python-modules/lmtpd/default.nix
@@ -1,9 +1,11 @@
-{ stdenv, buildPythonPackage, fetchPypi }:
+{ buildPythonPackage, fetchPypi, isPy3k, stdenv }:
 
 buildPythonPackage rec {
   pname = "lmtpd";
   version = "6.2.0";
 
+  disabled = !isPy3k;
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "2c6825d2ffa1de099440411a742f58e1b3e8deeb3345adcfd4c2c38d4baf62b3";
