From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packges.pydeck: add missing dependencies
Date: Sun, 08 May 2022 11:58:11 +0000
Message-ID: <172055.patch.782cf30599ac@nixpkgs.nixlore.dev>
In-Reply-To: <172055@nixpkgs.nixlore.dev>
References: <172055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172055/commits/782cf30599ac1a4f85b2f783728893f5e8876563
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydeck/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
index 9b15b842603e..1965faa95dc6 100644
--- a/pkgs/development/python-modules/pydeck/default.nix
+++ b/pkgs/development/python-modules/pydeck/default.nix
@@ -6,14 +6,23 @@
 , pythonOlder
 , pytestCheckHook
 , pandas
+, jinja2
+, numpy
+, traitlets
 }:
 
 buildPythonPackage rec {
   pname = "pydeck";
   version = "0.7.1";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
+  preBuild = ''
+    # unused
+    rm pyproject.toml
+  '';
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "907601c99f7510e16d27d7cb62bfa145216d166a2b5c9c50cfe2b65b032ebd2e";
@@ -22,12 +31,16 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pydeck" ];
 
   checkInputs = [ pytestCheckHook pandas ];
+
   # tries to start a jupyter server
   disabledTests = [ "test_nbconvert" ];
 
   propagatedBuildInputs = [
     ipykernel
     ipywidgets
+    jinja2
+    numpy
+    traitlets
   ];
 
   meta = with lib; {
