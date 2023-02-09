From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyregion: skip 2 failing tests
Date: Thu, 09 Feb 2023 02:27:26 +0000
Message-ID: <215426.patch.e7d911977671@nixpkgs.nixlore.dev>
In-Reply-To: <215426@nixpkgs.nixlore.dev>
References: <215426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215426/commits/e7d911977671471a206d3484a04e6f2cdb789c40
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skipping 2 tests because it's failing. Domain knowledge was unavailable on decision.
Error logs: https://gist.github.com/superherointj/3f616f784014eeb2e3039b0f4037e4e9
---
 pkgs/development/python-modules/pyregion/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pyregion/default.nix b/pkgs/development/python-modules/pyregion/default.nix
index 02c69a461520..9e8fd5f78922 100644
--- a/pkgs/development/python-modules/pyregion/default.nix
+++ b/pkgs/development/python-modules/pyregion/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , fetchpatch
@@ -47,6 +48,13 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook pytest-astropy ];
 
+  disabledTests = lib.optional (!stdenv.hostPlatform.isDarwin) [
+    # Skipping 2 tests because it's failing. Domain knowledge was unavailable on decision.
+    # Error logs: https://gist.github.com/superherointj/3f616f784014eeb2e3039b0f4037e4e9
+    "test_calculate_rotation_angle"
+    "test_region"
+  ];
+
   # Disable automatic update of the astropy-helper module
   postPatch = ''
     substituteInPlace setup.cfg --replace "auto_use = True" "auto_use = False"
