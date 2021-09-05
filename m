From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pillow: 8.3.1 -> 8.3.2
Date: Sun, 05 Sep 2021 08:51:13 +0000
Message-ID: <136770.patch.1bfd789f3ff6@nixpkgs.nixlore.dev>
In-Reply-To: <136770@nixpkgs.nixlore.dev>
References: <136770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136770/commits/1bfd789f3ff67eb3f72b0e2948b63bfc87d90e65
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disable test test_pyroma

(cherry picked from commit 9683168300c78f6e0001a6098251d3252048df0c)
---
 pkgs/development/python-modules/pillow/default.nix | 4 ++--
 pkgs/development/python-modules/pillow/generic.nix | 6 +++++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index af6c3d80deaf..c6bb944c232b 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -5,13 +5,13 @@
 
 import ./generic.nix (rec {
   pname = "Pillow";
-  version = "8.3.1";
+  version = "8.3.2";
 
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2cac53839bfc5cece8fdbe7f084d5e3ee61e1303cccc86511d351adcb9e2c792";
+    sha256 = "1361y215ydmdh4il1vay5831aqivmpwgzjqrphqjdiq0ipnz7qyx";
   };
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/pillow/generic.nix b/pkgs/development/python-modules/pillow/generic.nix
index 3e33f1a8aa0f..142aa1e9cf0d 100644
--- a/pkgs/development/python-modules/pillow/generic.nix
+++ b/pkgs/development/python-modules/pillow/generic.nix
@@ -18,7 +18,11 @@ buildPythonPackage rec {
   '';
 
   # Disable darwin tests which require executables: `iconutil` and `screencapture`
-  disabledTests = lib.optionals stdenv.isDarwin [
+  disabledTests = [
+    # pyroma version in 21.05 complains about python 3.10 reference in
+    # classifier tags
+    "test_pyroma"
+  ] ++ lib.optionals stdenv.isDarwin [
     "test_grab"
     "test_grabclipboard"
     "test_save"
