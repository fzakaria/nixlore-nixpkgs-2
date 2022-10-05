From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyregion: 2.0 -> 2.1.1
Date: Wed, 05 Oct 2022 20:32:25 +0000
Message-ID: <194642.patch.af03e7f59f11@nixpkgs.nixlore.dev>
In-Reply-To: <194642@nixpkgs.nixlore.dev>
References: <194642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194642/commits/af03e7f59f11de6c533b6101bc51e1da7017dd70
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to the latest upstream
- Fix tests
---
 pkgs/development/python-modules/pyregion/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyregion/default.nix b/pkgs/development/python-modules/pyregion/default.nix
index 6d33e18e4f91..1a6cf6ace29e 100644
--- a/pkgs/development/python-modules/pyregion/default.nix
+++ b/pkgs/development/python-modules/pyregion/default.nix
@@ -13,15 +13,15 @@
 
 buildPythonPackage rec {
   pname = "pyregion";
-  version = "2.0";
+  version = "2.1.1";
 
   # pypi src contains cython-produced .c files which don't compile
   # with python3.9
   src = fetchFromGitHub {
     owner = "astropy";
     repo = pname;
-    rev = version;
-    sha256 = "1izar7z606czcyws9s8bjbpb1xhqshpv5009rlpc92hciw7jv4kg";
+    rev = "v${version}";
+    sha256 = "sha256-xo+XbBJ2HKql9rd7Ma84JofRg8M4u6vmz44Qo8JhEBc=";
   };
 
   propagatedBuildInputs = [
@@ -33,9 +33,8 @@ buildPythonPackage rec {
   # Upstream patch needed for the test to pass
   patches = [
     (fetchpatch {
-      name = "conftest-astropy-3-fix.patch";
-      url = "https://github.com/astropy/pyregion/pull/136.patch";
-      sha256 = "13yxjxiqnhjy9gh24hvv6pnwx7qic2mcx3ccr1igjrc3f881d59m";
+      url = "https://github.com/astropy/pyregion/pull/157.patch";
+      sha256 = "sha256-FMPpwwbtCR8FDZWbD3Cmat7vu6AhyUezu2TOpUfujJE=";
     })
   ];
 
