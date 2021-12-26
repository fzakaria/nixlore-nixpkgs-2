From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.django-cache-memoize: init at 0.1.10
Date: Sun, 26 Dec 2021 00:33:16 +0000
Message-ID: <152160.patch.258fef3f7c66@nixpkgs.nixlore.dev>
In-Reply-To: <152160@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160/commits/258fef3f7c66e23cc4fe7ef157713eed5ebc76f6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-cache-memoize/default.nix          | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-cache-memoize/default.nix

diff --git a/pkgs/development/python-modules/django-cache-memoize/default.nix b/pkgs/development/python-modules/django-cache-memoize/default.nix
new file mode 100644
index 000000000000..2bfa65f25ed4
--- /dev/null
+++ b/pkgs/development/python-modules/django-cache-memoize/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+
+# docs
+, sphinx
+
+# tests
+, pytest-django
+, pytestCheckHook
+}:
+
+let
+  pname = "django-cache-memoize";
+  version = "0.1.10";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  disabled = pythonOlder "3.5";
+
+  src = fetchFromGitHub {
+    owner = "peterbe";
+    repo = pname;
+    # https://github.com/peterbe/django-cache-memoize/issues/60
+    rev = "4da1ba4639774426fa928d4a461626e6f841b4f3";
+    hash = "sha256-kOxtaYbKU07CPxfgE785H7VJvusQzWU5OsMWy/Ni2ek=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  postPatch = ''
+    substituteInPlace pytest.ini \
+      --replace "--cov=cache_memoize --cov-report xml --cov-report term --cov-report html" ""
+  '';
+
+  postInstall = ''
+    ${lib.getBin sphinx}/bin/sphinx-build docs $doc
+  '';
+
+  checkInputs = [
+    pytest-django
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "cache_memoize"
+  ];
+
+  meta = with lib; {
+    description = "Django utility for a memoization decorator that uses the Django cache framework";
+    homepage = "https://github.com/peterbe/django-cache-memoize";
+    changelog = "https://github.com/peterbe/django-cache-memoize/blob/master/CHANGELOG.rst";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e9fb29a35f5..def9d9d83e4d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2237,6 +2237,8 @@ in {
 
   django-cache-url = callPackage ../development/python-modules/django-cache-url { };
 
+  django-cache-memoize = callPackage ../development/python-modules/django-cache-memoize { };
+
   django-cacheops = callPackage ../development/python-modules/django-cacheops { };
 
   django_classytags = callPackage ../development/python-modules/django_classytags { };
