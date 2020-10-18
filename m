From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.pymc3: fix build
Date: Sun, 18 Oct 2020 10:37:44 +0000
Message-ID: <100955.patch.f447235c9718@nixpkgs.nixlore.dev>
In-Reply-To: <100955@nixpkgs.nixlore.dev>
References: <100955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100955/commits/f447235c9718ea70c5d65b8918ec2e6101a3db37
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(modified cherry-pick of commit 3c3295a02d68fac51a6cca14ab4fe972dc3492be)
---
 .../python-modules/pymc3/default.nix          | 22 +++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
index bda74c5063a6..bee0e4be65e3 100644
--- a/pkgs/development/python-modules/pymc3/default.nix
+++ b/pkgs/development/python-modules/pymc3/default.nix
@@ -14,6 +14,9 @@
 , pytest
 , nose
 , parameterized
+, fastprogress
+, typing-extensions
+, libredirect
 }:
 
 buildPythonPackage rec {
@@ -41,6 +44,8 @@ buildPythonPackage rec {
     h5py
     arviz
     packaging
+    fastprogress
+    typing-extensions
   ];
 
   checkInputs = [
@@ -52,11 +57,24 @@ buildPythonPackage rec {
   # The test suite is computationally intensive and test failures are not
   # indicative for package usability hence tests are disabled by default.
   doCheck = false;
+  pythonImportsCheck = [ "pymc3" ];
 
   # For some reason tests are run as a part of the *install* phase if enabled.
   # Theano writes compiled code to ~/.theano hence we set $HOME.
-  preInstall = "export HOME=$(mktemp -d)";
-  postInstall = "rm -rf $HOME";
+  # This branch is missing #97597 (and its predecessor #93560), meaning only
+  # "/tmp" is exempt from NIX_ENFORCE_PURITY's objections when theano is
+  # imported from within a nix build environment. Therefore use libredirect
+  # to convince the wrapper we are actually accessing "/tmp".
+  preInstall = ''
+    export HOME=$(mktemp -d)
+
+    export NIX_REDIRECTS=/tmp=$TMPDIR
+    export LD_PRELOAD=${libredirect}/lib/libredirect.so
+    export TEMP=/tmp
+    export TEMPDIR=/tmp
+    export TMP=/tmp
+    export TMPDIR=/tmp
+  '';
 
   meta = {
     description = "Bayesian estimation, particularly using Markov chain Monte Carlo (MCMC)";
