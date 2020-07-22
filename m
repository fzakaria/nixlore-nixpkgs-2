From: "ento" <ento.entotto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.crashtest: mirror the python version range specified in pyproject.toml
Date: Wed, 22 Jul 2020 19:49:44 +0000
Message-ID: <93669.patch.f962fda138a0@nixpkgs.nixlore.dev>
In-Reply-To: <93669@nixpkgs.nixlore.dev>
References: <93669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93669/commits/f962fda138a0a0bfae434076c8ba575ef3080a2b
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build crashtest with python35 fails with:

> ERROR: Package 'crashtest' requires a different Python: 3.5.9 not in
> '>=3.6,<4.0'
---
 pkgs/development/python-modules/crashtest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/crashtest/default.nix b/pkgs/development/python-modules/crashtest/default.nix
index e4c7fb839f91..9e6ff1f3d83d 100644
--- a/pkgs/development/python-modules/crashtest/default.nix
+++ b/pkgs/development/python-modules/crashtest/default.nix
@@ -1,9 +1,9 @@
-{ lib, buildPythonPackage, fetchFromGitHub, fetchPypi, isPy27, pytest }:
+{ lib, buildPythonPackage, fetchFromGitHub, fetchPypi, pythonAtLeast, pytest }:
 
 buildPythonPackage rec {
   pname = "crashtest";
   version = "0.3.0";
-  disabled = isPy27;
+  disabled = !(pythonAtLeast "3.6");
 
   src = fetchPypi {
     inherit pname version;
