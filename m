From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urlwatch: add dependencies these are needed for filters and reporters
Date: Fri, 26 May 2023 23:08:14 +0000
Message-ID: <234318.patch.885e601e67f6@nixpkgs.nixlore.dev>
In-Reply-To: <234318@nixpkgs.nixlore.dev>
References: <234318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234318/commits/885e601e67f61e8c1f633070975f2a09af315a59
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/urlwatch/default.nix | 35 +++++++++++++++++-----
 pkgs/top-level/all-packages.nix            |  4 +++
 2 files changed, 32 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/urlwatch/default.nix b/pkgs/tools/networking/urlwatch/default.nix
index 885304d9fdb1..21f4314509a4 100644
--- a/pkgs/tools/networking/urlwatch/default.nix
+++ b/pkgs/tools/networking/urlwatch/default.nix
@@ -1,8 +1,24 @@
 { lib
 , fetchFromGitHub
 , python3Packages
+, tesseract
+
+, variant ? "small"
+
+, withPushbulletReporter ? variant == "full"
+, withMatrixReporter ? variant == "full"
+, withColoredStdoutReporter ? variant == "full"
+, withXMPPReporter ? variant == "full"
+
+, withOCRFilter ? variant == "full"
+, withPdf2textFilter ? variant == "full"
+, withHtml2textFilter ? variant == "full"
+, withBeautifyFilter ? variant == "full"
+, withJqFilter ? variant == "full"
 }:
 
+assert lib.elem variant [ "full" "small" ];
+
 python3Packages.buildPythonApplication rec {
   pname = "urlwatch";
   version = "2.28";
@@ -14,21 +30,26 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-dGohG2+HrsuKegPAn1fmpLYPpovEEUsx+C/0sp2/cX0=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  buildInputs = lib.optional withOCRFilter tesseract;
+
+  propagatedBuildInputs = (with python3Packages; [
     appdirs
     cssselect
-    jq
     keyring
     lxml
-    markdown2
-    matrix-client
     minidb
-    pushbullet-py
-    pycodestyle
     pyppeteer
     pyyaml
     requests
-  ];
+  ] ++ lib.optionals withOCRFilter [ pytesseract pillow ]
+    ++ lib.optional withPdf2textFilter pdftotext
+    ++ lib.optional (withHtml2textFilter || withBeautifyFilter) beautifulsoup4
+    ++ lib.optional withJqFilter jq
+    ++ lib.optional withPushbulletReporter pushbullet-py
+    ++ lib.optionals withMatrixReporter [ markdown2 matrix-client ]
+    ++ lib.optional withColoredStdoutReporter colorama
+    ++ lib.optional withXMPPReporter aioxmpp
+  );
 
   # no tests
   doCheck = false;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 373e4f383ed3..cc746b33f543 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13922,6 +13922,10 @@ with pkgs;
 
   urlwatch = callPackage ../tools/networking/urlwatch { };
 
+  urlwatch-full = callPackage ../tools/networking/urlwatch {
+    variant = "full";
+  };
+
   vals = callPackage ../tools/security/vals { };
 
   valum = callPackage ../development/web/valum { };
