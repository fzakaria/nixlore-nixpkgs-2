From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python.buildPythonPackage: Add support for maturin
Date: Tue, 05 Jan 2021 03:12:37 +0000
Message-ID: <108447.patch.b92c8bf204cb@nixpkgs.nixlore.dev>
In-Reply-To: <108447@nixpkgs.nixlore.dev>
References: <108447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108447/commits/b92c8bf204cb3873232241fc50db4c46293db941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/mk-python-derivation.nix           | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 527d10a2ced6..f7e78416f57b 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -26,6 +26,9 @@
 , eggUnpackHook
 , eggBuildHook
 , eggInstallHook
+
+, rustPlatform
+, maturin
 }:
 
 { name ? "${attrs.pname}-${attrs.version}"
@@ -94,8 +97,15 @@
 
 , doCheck ? config.doCheckByDefault or false
 
+# maturin
+, maturinDoCheck ? false
+, maturinBuildInputs ? []
+
 , ... } @ attrs:
 
+if (format == "maturin" && python.pythonOlderThan "3.6" && (!python.isPyPy))
+then throw "Format maturin requires at least Python 3.6"
+else
 
 # Keep extra attributes from `attrs`, e.g., `patchPhase', etc.
 if disabled
@@ -109,6 +119,20 @@ let
     "disabled" "checkPhase" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts" "format"
   ]) // {
 
+    src = if (format == "maturin") then
+      rustPlatform.buildRustPackage rec {
+         inherit (attrs);
+
+         name = "${name}-maturin-wheel";
+         src = attrs.src;
+         buildTool = "maturin";
+
+         nativeBuildInputs = [ maturin python ] ++ nativeBuildInputs;
+
+         buildInputs = maturinBuildInputs;
+      }
+    else attrs.src;
+
     name = namePrefix + name;
 
     nativeBuildInputs = [
