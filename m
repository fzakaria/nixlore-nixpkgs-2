From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/31] python310Packages.sphinxcontrib-openapi: remove *-nspkg.pth file
Date: Fri, 21 Jul 2023 07:34:33 +0000
Message-ID: <244625.patch.3b3f73a8c9a2@nixpkgs.nixlore.dev>
In-Reply-To: <244625@nixpkgs.nixlore.dev>
References: <244625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244625/commits/3b3f73a8c9a260b9b775b7b9d27763da5035993e
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-openapi/default.nix   | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
index fe68cbf961fe..6d041b9eb05d 100644
--- a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
@@ -3,8 +3,8 @@
 , deepmerge
 , fetchPypi
 , fetchpatch
-, isPy27
 , setuptools-scm
+, setuptoolsLegacyNamespaceHook
 , jsonschema
 , picobox
 , pyyaml
@@ -15,14 +15,18 @@
 buildPythonPackage rec {
   pname = "sphinxcontrib-openapi";
   version = "0.8.1";
-  disabled = isPy27;
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-BPz4fCWTRRYqUEzj3+4PcTifUHw3l3mNxTHHdImVtOs=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  nativeBuildInputs = [
+    setuptools-scm
+    setuptoolsLegacyNamespaceHook
+  ];
+
   propagatedBuildInputs = [
     deepmerge
     jsonschema
