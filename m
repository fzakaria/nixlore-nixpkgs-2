From: "yuu" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] parsifal: init at 2.2.0
Date: Sat, 15 Oct 2022 20:08:25 +0000
Message-ID: <196189.patch.2ffd37bc0919@nixpkgs.nixlore.dev>
In-Reply-To: <196189@nixpkgs.nixlore.dev>
References: <196189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196189/commits/2ffd37bc09198375f3c0780b2d2eb0b0d0756a4f
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/engineering/parsifal/default.nix  | 121 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 123 insertions(+)
 create mode 100644 pkgs/applications/science/engineering/parsifal/default.nix

diff --git a/pkgs/applications/science/engineering/parsifal/default.nix b/pkgs/applications/science/engineering/parsifal/default.nix
new file mode 100644
index 000000000000..8ba0ab03516a
--- /dev/null
+++ b/pkgs/applications/science/engineering/parsifal/default.nix
@@ -0,0 +1,121 @@
+{ lib
+, stdenv
+, buildPythonApplication
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+# requirements/local.txt
+, django-debug-toolbar
+, django_silk
+, ipython
+, towncrier
+# requirements/base.txt
+, beautifulsoup4
+, bibtexparser
+, dj-database-url
+, django
+, django-compressor
+, django-crispy-forms
+, pillow
+, psycopg2
+, python-decouple
+, python-docx
+, pytz
+, requests
+, xlwt
+# requirements/production.txt
+, gunicorn
+, sentry-sdk
+# requirements/tests.txt
+, factory_boy
+, flake8
+, isort
+}:
+
+let parsifal = buildPythonApplication rec {
+  pname = "parsifal";
+  version = "2.2.0";
+  disabled = pythonOlder "3.9";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "vitorfs";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-2Vhjv7eN+iTg7vsfscbuutw2Bai2P/HXWfvSMOxsO/0=";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements/local.txt \
+      --replace "==" ">=" \
+      --replace "git+git://github.com/jazzband/django-silk.git#egg=django-silk" "django-silk"
+
+    substituteInPlace requirements/base.txt \
+      --replace "==" ">="
+
+    substituteInPlace requirements/production.txt \
+      --replace "==" ">="
+
+    substituteInPlace requirements/tests.txt \
+      --replace "==" ">="
+  '';
+
+  propagatedBuildInputs = [
+    # requirements/local.txt
+    django-debug-toolbar
+    django_silk
+    ipython
+    towncrier
+
+    # requirements/base.txt
+    beautifulsoup4
+    bibtexparser
+    dj-database-url
+    django
+    django-compressor
+    django-crispy-forms
+    pillow
+    psycopg2
+    python-decouple
+    python-docx
+    pytz
+    requests
+    xlwt
+
+    # requirements/production.txt
+    gunicorn
+    sentry-sdk
+  ];
+
+  checkInputs = [
+    factory_boy
+    flake8
+    isort
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "parsifal"
+  ];
+
+  # disabledTests = [
+  # ];
+
+  doCheck = false;
+
+  passthru.tests = {
+    default = parsifal.overridePythonAttrs (oldAttrs: {
+      doCheck = true;
+    });
+  };
+
+  meta = with lib; {
+    description = "Systematic literature review tool based on Kitchenham's software engineering guidelines";
+    homepage = "https://parsif.al/";
+    changelog = "https://github.com/vitorfs/parsifal/releases";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      yuu
+    ];
+  };
+}; in parsifal
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c8775a8e0da..9d67db0b01f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35567,6 +35567,8 @@ with pkgs;
 
   jflap = callPackage ../applications/science/engineering/jflap { };
 
+  parsifal = python3.pkgs.callPackage ../applications/science/engineering/parsifal { };
+
   strictdoc = python3.pkgs.callPackage ../applications/science/engineering/strictdoc { };
 
   ### SCIENCE / ELECTRONICS
