From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.django-libsass: init at 0.9
Date: Wed, 10 May 2023 21:25:58 +0000
Message-ID: <231169.patch.e1947d1cc2bf@nixpkgs.nixlore.dev>
In-Reply-To: <231169@nixpkgs.nixlore.dev>
References: <231169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231169/commits/e1947d1cc2bfd55e941ac56f3447e7a4cd934a69
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-libsass/default.nix | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-libsass/default.nix

diff --git a/pkgs/development/python-modules/django-libsass/default.nix b/pkgs/development/python-modules/django-libsass/default.nix
new file mode 100644
index 000000000000..181abfafd148
--- /dev/null
+++ b/pkgs/development/python-modules/django-libsass/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# dependencies
+, django-compressor
+, libsass
+
+# tests
+, django
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "django-libsass";
+  version = "0.9";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "torchbox";
+    repo = "django-libsass";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-54AlRVmit0rtG1jx7O+XyA1vXLHCfoNPjHkHCQaaybA=";
+  };
+
+  propagatedBuildInputs = [
+    django-compressor
+    libsass
+  ];
+
+  nativeCheckInputs = [
+    django
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} ./runtests.py
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "A django-compressor filter to compile SASS files using libsass";
+    homepage = "https://github.com/torchbox/django-libsass";
+    changelog = "https://github.com/torchbox/django-libsass/blob/${src.rev}/CHANGELOG.txt";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df6240d9eec3..bc5537343022 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2693,6 +2693,8 @@ self: super: with self; {
 
   django-js-reverse = callPackage ../development/python-modules/django-js-reverse { };
 
+  django-libsass = callPackage ../development/python-modules/django-libsass { };
+
   django-logentry-admin = callPackage ../development/python-modules/django-logentry-admin { };
 
   django-login-required-middleware = callPackage ../development/python-modules/django-login-required-middleware { };
