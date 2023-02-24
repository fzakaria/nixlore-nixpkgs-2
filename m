From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] python310Packages.napari-plugin-engine: equalize
Date: Fri, 24 Feb 2023 20:33:30 +0000
Message-ID: <218077.patch.266618d20b51@nixpkgs.nixlore.dev>
In-Reply-To: <218077@nixpkgs.nixlore.dev>
References: <218077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218077/commits/266618d20b5177f47f565bc4b27a3fa78c8e900b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../napari-plugin-engine/default.nix           | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/napari-plugin-engine/default.nix b/pkgs/development/python-modules/napari-plugin-engine/default.nix
index 969351a41a88..226f43397ab3 100644
--- a/pkgs/development/python-modules/napari-plugin-engine/default.nix
+++ b/pkgs/development/python-modules/napari-plugin-engine/default.nix
@@ -3,22 +3,30 @@
 , fetchFromGitHub
 , setuptools-scm
 , pytestCheckHook
-}: buildPythonPackage rec {
+}:
+
+buildPythonPackage rec {
   pname = "napari-plugin-engine";
   version = "0.2.0";
+
   src = fetchFromGitHub {
     owner = "napari";
     repo = pname;
     rev = "v${version}";
     sha256 = "sha256-cKpCAEYYRq3UPje7REjzhEe1J9mmrtXs8TBnxWukcNE=";
   };
-  nativeBuildInputs = [ setuptools-scm ];
-  nativeCheckInputs = [ pytestCheckHook ];
-  doCheck = false;
+
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  # Circular dependency: napari
+  doCheck = false;
+
   meta = with lib; {
-    description = "A fork of pluggy for napari - plugin management package";
+    description = "First generation napari plugin engine";
     homepage = "https://github.com/napari/napari-plugin-engine";
     license = licenses.mit;
     maintainers = with maintainers; [ SomeoneSerge ];
