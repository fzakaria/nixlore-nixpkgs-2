From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pypy3Packages.greenlet: Set null for pypi
Date: Sat, 18 Mar 2023 09:02:17 +0000
Message-ID: <221792.patch.63a3c7c63669@nixpkgs.nixlore.dev>
In-Reply-To: <221792@nixpkgs.nixlore.dev>
References: <221792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221792/commits/63a3c7c636697fd5dbe4bc9acb74555a69d915fd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Greenlet is provided as a built-in package on pypy and uninstalling and
replacing it does not work.

Set it to null, to make it disappear as a dependency, instead of marking
it as disabled, which also disables reverse dependencies.

Co-Authored-By: Jean-Paul Calderone <exarkun@twistedmatrix.com>
---
 pkgs/development/python-modules/greenlet/default.nix | 1 -
 pkgs/top-level/python-packages.nix                   | 3 ++-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/greenlet/default.nix b/pkgs/development/python-modules/greenlet/default.nix
index e8a4e862b78e..3c5049a8a619 100644
--- a/pkgs/development/python-modules/greenlet/default.nix
+++ b/pkgs/development/python-modules/greenlet/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage rec {
   pname = "greenlet";
   version = "2.0.2";
   format = "setuptools";
-  disabled = isPyPy; # builtin for pypy
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 999f0e190472..d900cef9ec56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4180,7 +4180,8 @@ self: super: with self; {
 
   greeneye-monitor = callPackage ../development/python-modules/greeneye-monitor { };
 
-  greenlet = callPackage ../development/python-modules/greenlet { };
+  # built-in for pypi
+  greenlet = if isPyPy then null else callPackage ../development/python-modules/greenlet { };
 
   grequests = callPackage ../development/python-modules/grequests { };
 
