From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] staticjinja: 0.4.0 -> 1.0.3
Date: Wed, 27 Jan 2021 04:03:04 +0000
Message-ID: <110910.patch.7e33a28b4b34@nixpkgs.nixlore.dev>
In-Reply-To: <110910@nixpkgs.nixlore.dev>
References: <110910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110910/commits/7e33a28b4b34017c96e78199347845b2c9e252d8
X-GitHub-Login: polyrtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/staticjinja/default.nix      | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
index d49bae2eab91..a49f6a4fdfc6 100644
--- a/pkgs/development/python-modules/staticjinja/default.nix
+++ b/pkgs/development/python-modules/staticjinja/default.nix
@@ -6,12 +6,16 @@
 , easywatch
 , jinja2
 , pytestCheckHook
+, pytest-check
+, fetchPypi
 , markdown
+, sphinx
+, sphinx_rtd_theme
 }:
 
 buildPythonPackage rec {
   pname = "staticjinja";
-  version = "0.4.0";
+  version = "1.0.3";
 
   disabled = isPy27; # 0.4.0 drops python2 support
 
@@ -21,7 +25,7 @@ buildPythonPackage rec {
     owner = "staticjinja";
     repo = pname;
     rev = version;
-    sha256 = "0pysk8pzmcg1nfxz8m4i6bvww71w2zg6xp33zgg5vrf8yd2dfx9i";
+    sha256 = "12rpv5gv64i5j4w98wm1444xnnmarcn3pg783j3fkkzc58lk5wwj";
   };
 
   propagatedBuildInputs = [
@@ -32,13 +36,18 @@ buildPythonPackage rec {
 
   checkInputs = [
     pytestCheckHook
+    pytest-check
     markdown
+    sphinx_rtd_theme
+    sphinx
   ];
 
-  # Import paths differ by a "build/lib" subdirectory, but the files are
-  # the same, so we ignore import mismatches.
   preCheck = ''
+    # Import paths differ by a "build/lib" subdirectory, but the files are
+    # the same, so we ignore import mismatches.
     export PY_IGNORE_IMPORTMISMATCH=1
+    # The tests need to find and call the installed staticjinja executable
+    export PATH="$PATH:$out/bin";
   '';
 
   meta = with lib; {
