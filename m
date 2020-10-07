From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 07 Oct 2020 09:55:20 +0000
Message-ID: <99938.patch.7284464a8db4@nixpkgs.nixlore.dev>
In-Reply-To: <99938@nixpkgs.nixlore.dev>
References: <99938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99938/commits/7284464a8db4deaddb28e23d0819a2d9a4647b2a
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-re2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-re2/default.nix b/pkgs/development/python-modules/google-re2/default.nix
index 1c3d63f817a1..a2dbf512b895 100644
--- a/pkgs/development/python-modules/google-re2/default.nix
+++ b/pkgs/development/python-modules/google-re2/default.nix
@@ -1,9 +1,9 @@
-{ lib, buildPythonPackage, pythonAtLeast, fetchPypi, pybind11, re2, six }:
+{ lib, buildPythonPackage, pythonOlder, fetchPypi, pybind11, re2, six }:
 
 buildPythonPackage rec {
   pname = "google-re2";
   version = "0.1.20210601";
-  disabled = !pythonAtLeast "3.6";
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
