From: "Philippe Schaaf" <philippe.schaaf@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-swagger-ui-tag: init at 0.4.0
Date: Wed, 17 Aug 2022 08:39:07 +0000
Message-ID: <187080.patch.52487697902c@nixpkgs.nixlore.dev>
In-Reply-To: <187080@nixpkgs.nixlore.dev>
References: <187080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187080/commits/52487697902c7a48b31569d033659bff00a618bd
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Philippe Schaaf <philippe.schaaf@secunet.com>
---
 .../mkdocs-swagger-ui-tag/default.nix         | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
new file mode 100644
index 000000000000..df7ecd71697f
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
@@ -0,0 +1,31 @@
+{ buildPythonPackage
+, drawio-headless
+, fetchPypi
+, isPy3k
+, lib
+, mkdocs
+, beautifulsoup4
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-swagger-ui-tag";
+  version = "0.4.0";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-4fPn+WDHMAo3cywrMs/EoSFoBEnMYdofAeAkgwOIAb4=";
+  };
+
+  propagatedBuildInputs = [ mkdocs beautifulsoup4 ];
+
+  pythonImportsCheck = [ "mkdocs_swagger_ui_tag" ];
+
+  meta = with lib; {
+    description = "A MkDocs plugin supports for add Swagger UI in page.";
+    homepage = "https://github.com/Blueswen/mkdocs-swagger-ui-tag";
+    license = licenses.mit;
+    maintainers = with maintainers; [ snpschaaf ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 12c294bdd5c6..f9df1c5ee559 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5389,6 +5389,7 @@ in {
   mkdocs-material-extensions = callPackage ../development/python-modules/mkdocs-material/mkdocs-material-extensions.nix { };
   mkdocs-minify = callPackage ../development/python-modules/mkdocs-minify { };
   mkdocs-redirects = callPackage ../development/python-modules/mkdocs-redirects { };
+  mkdocs-swagger-ui-tag = callPackage ../development/python-modules/mkdocs-swagger-ui-tag { };
 
   mkl-service = callPackage ../development/python-modules/mkl-service { };
 
