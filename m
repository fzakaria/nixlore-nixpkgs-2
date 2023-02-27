From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-compression-middleware: init at 0.4.2
Date: Mon, 27 Feb 2023 18:32:04 +0000
Message-ID: <218661.patch.d928451e6d9d@nixpkgs.nixlore.dev>
In-Reply-To: <218661@nixpkgs.nixlore.dev>
References: <218661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218661/commits/d928451e6d9d5ff6dd0d117e3fadc620d4609b3a
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-compression-middleware/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-compression-middleware/default.nix

diff --git a/pkgs/development/python-modules/django-compression-middleware/default.nix b/pkgs/development/python-modules/django-compression-middleware/default.nix
new file mode 100644
index 000000000000..7857ae74834b
--- /dev/null
+++ b/pkgs/development/python-modules/django-compression-middleware/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, django
+, zstandard
+, brotli
+}:
+
+buildPythonPackage rec {
+  pname = "django-compression-middleware";
+  version = "0.4.2";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-cdS80JVGz4h4MVCsZGfrQWhZlTR3Swm4Br4wFxOcKVs=";
+  };
+
+  propagatedBuildInputs = [
+    django
+    zstandard
+    brotli
+  ];
+
+  meta = with lib; {
+    description = "Django middleware to compress responses using several algorithms";
+    homepage = "https://github.com/friedelwolff/django-compression-middleware";
+    changelog = "https://github.com/friedelwolff/django-compression-middleware/releases/tag/v${version}";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ e1mo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08f7417ac863..b4773c063d2f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2563,6 +2563,8 @@ self: super: with self; {
 
   django-compressor = callPackage ../development/python-modules/django-compressor { };
 
+  django-compression-middleware = callPackage ../development/python-modules/django-compression-middleware { };
+
   django-configurations = callPackage ../development/python-modules/django-configurations { };
 
   django_contrib_comments = callPackage ../development/python-modules/django_contrib_comments { };
