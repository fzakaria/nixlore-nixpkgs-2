From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.django-pattern-library: init at 1.0.0
Date: Mon, 27 Feb 2023 10:18:28 +0000
Message-ID: <218587.patch.1153bb884e19@nixpkgs.nixlore.dev>
In-Reply-To: <218587@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587/commits/1153bb884e199dca10e2c4714b7e70c62214542b
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-pattern-library/default.nix        | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-pattern-library/default.nix

diff --git a/pkgs/development/python-modules/django-pattern-library/default.nix b/pkgs/development/python-modules/django-pattern-library/default.nix
new file mode 100644
index 000000000000..40cc4f64188a
--- /dev/null
+++ b/pkgs/development/python-modules/django-pattern-library/default.nix
@@ -0,0 +1,55 @@
+{ beautifulsoup4
+, buildPythonPackage
+, django
+, fetchFromGitHub
+, lib
+, markdown
+, poetry-core
+, python
+, pyyaml
+}:
+
+buildPythonPackage rec {
+  pname = "django-pattern-library";
+  version = "1.0.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "torchbox";
+    rev = "v${version}";
+    sha256 = "sha256-V299HpbfNLa9cpVhBfzD41oe95xqh+ktQVMMVvm5Xao=";
+  };
+
+  propagatedBuildInputs = [
+    django
+    pyyaml
+    markdown
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+    --replace poetry.masonry.api poetry.core.masonry.api
+  '';
+
+  nativeBuildInputs = [ poetry-core ];
+
+  checkInputs = [
+    beautifulsoup4
+  ];
+
+  checkPhase = ''
+    export DJANGO_SETTINGS_MODULE=tests.settings.dev
+    ${python.interpreter} -m django test
+  '';
+
+  pythonImportsCheck = [ "pattern_library" ];
+
+  meta = with lib; {
+    description = "UI pattern libraries for Django templates";
+    homepage = "https://github.com/torchbox/django-pattern-library/";
+    changelog = "https://github.com/torchbox/django-pattern-library/blob/v${version}/CHANGELOG.md";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ sephi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1986b260d321..52b6d13d9fbd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2669,6 +2669,8 @@ self: super: with self; {
 
   django-paintstore = callPackage ../development/python-modules/django-paintstore { };
 
+  django-pattern-library = callPackage ../development/python-modules/django-pattern-library { };
+
   django-pglocks = callPackage ../development/python-modules/django-pglocks { };
 
   django-phonenumber-field = callPackage ../development/python-modules/django-phonenumber-field { };
