From: "John Collins" <collins@braincorporation.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Apply suggestions from code review
Date: Sun, 28 Jun 2020 02:17:45 +0000
Message-ID: <91701.patch.f518506ae413@nixpkgs.nixlore.dev>
In-Reply-To: <91701@nixpkgs.nixlore.dev>
References: <91701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91701/commits/f518506ae4138ec93601bc15e50c2c9571fddb52
X-GitHub-Login: cartesian-theatrics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply's jonringer's generous suggestions.

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 .../python-modules/fbprophet/default.nix          |  1 -
 .../development/python-modules/pystan/default.nix | 15 +++++++--------
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/fbprophet/default.nix b/pkgs/development/python-modules/fbprophet/default.nix
index f72a3eac5cbe..4394bdf0668f 100644
--- a/pkgs/development/python-modules/fbprophet/default.nix
+++ b/pkgs/development/python-modules/fbprophet/default.nix
@@ -44,7 +44,6 @@ in buildPythonPackage rec {
     cd fbprophet/tests/ && ${python.interpreter} -m unittest discover
   '';
 
-
   meta = with stdenv.lib; {
     homepage = "https://github.com/facebook/prophet";
     description = "Prophet is a procedure for forecasting time series data based on an additive model where non-linear trends are fit with yearly, weekly, and daily seasonality, plus holiday effects.";
diff --git a/pkgs/development/python-modules/pystan/default.nix b/pkgs/development/python-modules/pystan/default.nix
index db001f6dfef0..b163b3fdeac2 100644
--- a/pkgs/development/python-modules/pystan/default.nix
+++ b/pkgs/development/python-modules/pystan/default.nix
@@ -1,9 +1,8 @@
-{
-  stdenv,
-  buildPythonPackage,
-  fetchPypi,
-  cython,
-  numpy
+{ stdenv
+,  buildPythonPackage
+,  fetchPypi
+,  cython
+,  numpy
 }:
 
 buildPythonPackage rec {
@@ -15,8 +14,8 @@ buildPythonPackage rec {
     sha256 = "0f5hbv9dhsx3b5yn5kpq5pwi1kxzmg4mdbrndyz2p8hdpj6sv2zs";
   };
 
-  buildInputs = [ numpy cython ];
-  propagatedBuildInputs = [ ];
+  nativeBuildInputs = [ cython ];
+  propagatedBuildInputs = [ numpy ];
 
   doCheck = false;
 
