From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless: Fix build
Date: Sat, 12 Dec 2020 11:52:19 +0000
Message-ID: <106736.patch.a5cbf7666591@nixpkgs.nixlore.dev>
In-Reply-To: <106736@nixpkgs.nixlore.dev>
References: <106736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106736/commits/a5cbf76665912fc78648e1c598480c9242fc84a3
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

paperless wasn't building because django-cors-headers didn't
build anymore with the pinned django version.

I tested the paperless service (editd a few documents) and it works
fine, even with django unpinned.
---
 .../applications/office/paperless/default.nix |  6 ------
 .../paperless/python-modules/default.nix      | 19 -------------------
 2 files changed, 25 deletions(-)

diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
index ebd057da5ce1..499078611fcb 100644
--- a/pkgs/applications/office/paperless/default.nix
+++ b/pkgs/applications/office/paperless/default.nix
@@ -111,15 +111,9 @@ let
     {
       pyocr = pyocrWithUserTesseract super;
 
-      # Paperless only supports Django 2.0
-      django = customPkgs.django_2_0;
-
       # Paperless is incompatible with factory_boy >= 3
       factory_boy = customPkgs.factory_boy_2_12_0;
 
-      # The current version of django_extensions is incompatible with django 2.0
-      django_extensions = customPkgs.django_extensions_2_2_8;
-
       # These are pre-release versions, hence they are private to this pkg
       django-filter = self.callPackage ./python-modules/django-filter.nix {};
       django-crispy-forms = self.callPackage ./python-modules/django-crispy-forms.nix {};
diff --git a/pkgs/applications/office/paperless/python-modules/default.nix b/pkgs/applications/office/paperless/python-modules/default.nix
index 4c5510ebb743..e1fb227614fc 100644
--- a/pkgs/applications/office/paperless/python-modules/default.nix
+++ b/pkgs/applications/office/paperless/python-modules/default.nix
@@ -1,24 +1,5 @@
 pyPkgs: fetchFromGitHub:
 {
-  django_2_0 = pyPkgs.django_2.overridePythonAttrs (old: rec {
-    version = "2.0.12";
-    src = pyPkgs.fetchPypi {
-      inherit (old) pname;
-      inherit version;
-      sha256 = "15s8z54k0gf9brnz06521bikm60ddw5pn6v3nbvnl47j1jjsvwz2";
-    };
-  });
-
-  django_extensions_2_2_8 = pyPkgs.django_extensions.overridePythonAttrs (old: rec {
-    version = "2.2.8";
-    src = fetchFromGitHub {
-      owner = old.pname;
-      repo = old.pname;
-      rev = version;
-      sha256 = "1gd3nykwzh3azq1p9cvgkc3l5dwrv7y86sfjxd9llbyj8ky71iaj";
-    };
-  });
-
   factory_boy_2_12_0 = pyPkgs.factory_boy.overridePythonAttrs (old: rec {
     version = "2.12.0";
     src = pyPkgs.fetchPypi {
