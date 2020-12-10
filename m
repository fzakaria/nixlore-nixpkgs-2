From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.psautohint: fix test failures due to pytest 6
Date: Thu, 10 Dec 2020 22:23:07 +0000
Message-ID: <106609.patch.fd6784ab136c@nixpkgs.nixlore.dev>
In-Reply-To: <106609@nixpkgs.nixlore.dev>
References: <106609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106609/commits/fd6784ab136c01f3ba6e42ab3a62c9392b4f6f4f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_hashmap_old_version would fail occasionally since pytest 6, so we
disable the test if the package is overriden to use pytest 6 and default
to pytest 5 for the tests.

See: https://github.com/adobe-type-tools/psautohint/issues/284#issuecomment-742800965
---
 pkgs/development/python-modules/psautohint/default.nix | 8 +++++++-
 pkgs/top-level/python-packages.nix                     | 4 +++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psautohint/default.nix b/pkgs/development/python-modules/psautohint/default.nix
index fb9237c89344..0b94fd2e2bc0 100644
--- a/pkgs/development/python-modules/psautohint/default.nix
+++ b/pkgs/development/python-modules/psautohint/default.nix
@@ -4,6 +4,10 @@
 , pytest, pytestcov, pytest_xdist, pytest-randomly
 }:
 
+let
+  pytestSix = lib.versionAtLeast pytest.version "6.0";
+in
+
 buildPythonPackage rec {
   pname = "psautohint";
   version = "2.1.2";
@@ -29,7 +33,9 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ fonttools lxml fs ];
 
   checkInputs = [ pytest pytestcov pytest_xdist pytest-randomly ];
-  checkPhase = "pytest tests";
+  checkPhase = ''
+    pytest tests ${lib.optionalString pytestSix "-k 'not test_hashmap_old_version'"}
+  '';
 
   meta = with lib; {
     description = "Script to normalize the XML and other data inside of a UFO";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d5a8dc7bb261..78f0b69236f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4833,7 +4833,9 @@ in {
 
   prox-tv = callPackage ../development/python-modules/prox-tv { };
 
-  psautohint = callPackage ../development/python-modules/psautohint { };
+  psautohint = callPackage ../development/python-modules/psautohint {
+    pytest = self.pytest_5;
+  };
 
   psd-tools = callPackage ../development/python-modules/psd-tools { };
 
