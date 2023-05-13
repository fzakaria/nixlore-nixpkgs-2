From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pretalx: init 2.3.1-494
Date: Sat, 13 May 2023 15:38:54 +0000
Message-ID: <231684.patch.6e0c283a3b76@nixpkgs.nixlore.dev>
In-Reply-To: <231684@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684/commits/6e0c283a3b762238601d567c4f04e9ddc92234e6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/pretalx/default.nix | 140 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   2 +
 2 files changed, 142 insertions(+)
 create mode 100644 pkgs/servers/web-apps/pretalx/default.nix

diff --git a/pkgs/servers/web-apps/pretalx/default.nix b/pkgs/servers/web-apps/pretalx/default.nix
new file mode 100644
index 000000000000..5901ca8afc4c
--- /dev/null
+++ b/pkgs/servers/web-apps/pretalx/default.nix
@@ -0,0 +1,140 @@
+{ lib
+, gettext
+, python3
+, fetchFromGitHub
+, nixosTests
+, pretalx
+}:
+
+let
+  python = python3.override {
+    packageOverrides = self: super: {
+    };
+  };
+in
+python.pkgs.buildPythonApplication rec {
+  pname = "pretalx";
+  version = "2.3.1-494";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "pretalx";
+    repo = "pretalx";
+    rev = "4b83cfd0f257fbf2dd5e34018cb47c825c3f1dec";
+    hash = "sha256-3Ziqg7F0tJiMgxvhDK5rsBioo5Zyq9E5rz2BP4STwmE=";
+  };
+
+  outputs = [
+    "out"
+    "static"
+  ];
+
+  sourceRoot = "source/src";
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "django-filter==23.2" "django-filter" \
+      --replace "django-formtools~=2.3.0" "django-formtools" \
+      --replace "requests~=2.30.0" "requests"
+  '';
+
+  nativeBuildInputs = [
+    gettext
+  ];
+
+  propagatedBuildInputs = with python.pkgs; [
+    beautifulsoup4
+    bleach
+    celery
+    csscompressor
+    cssutils
+    defusedcsv
+    django
+    django-bootstrap4
+    django-compressor
+    django-context-decorator
+    django-countries
+    django-csp
+    django-filter
+    django-formset-js-improved
+    django-formtools
+    django-hierarkey
+    django-i18nfield
+    django-libsass
+    django-scopes
+    djangorestframework
+    inlinestyler
+    libsass
+    markdown
+    pillow
+    publicsuffixlist
+    python-dateutil
+    pytz
+    qrcode
+    reportlab
+    requests
+    rules
+    urlman
+    vobject
+    whitenoise
+    zxcvbn
+  ];
+
+  passthru.optional-dependencies = {
+    mysql = with python.pkgs; [
+      mysqlclient
+    ];
+    postgres = with python.pkgs; [
+      psycopg2
+    ];
+    redis = with python.pkgs; [
+      django-redis
+      redis
+    ];
+  };
+
+  postInstall = ''
+    mkdir -p $out/bin
+    cp ./manage.py $out/bin/pretalx-manage
+
+    # the processed source files are in the static output
+    rm -rf $out/${python.sitePackages}/pretalx/static
+
+    # copy generated static files into dedicated output
+    mkdir -p $static
+    cp -r ./static.dist/** $static/
+
+  '';
+
+  nativeCheckInputs = with python3.pkgs; [
+    faker
+    freezegun
+    pytest-django
+    pytest-mock
+    pytest-xdist
+    pytestCheckHook
+    responses
+  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
+
+  disabledTests = [
+    # Expected to perform X queries or less but Y were done
+    "test_schedule_export_public"
+    "test_schedule_frab_json_export"
+    "test_schedule_frab_xml_export"
+  ];
+
+  passthru = {
+    inherit python;
+    PYTHONPATH = "${python.pkgs.makePythonPath propagatedBuildInputs}:${pretalx.outPath}/${python.sitePackages}";
+    tests = {
+      inherit (nixosTests) pretalx;
+    };
+  };
+
+  meta = with lib; {
+    description = "Conference planning tool: CfP, scheduling, speaker management";
+    homepage = "https://github.com/pretalx/pretalx";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68bed0c68649..24b025bddcfa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33365,6 +33365,8 @@ with pkgs;
 
   pika-backup = callPackage ../applications/backup/pika-backup { };
 
+  pretalx = callPackage ../servers/web-apps/pretalx { };
+
   pur = callPackage ../development/tools/pur { };
 
   purple-discord = callPackage ../applications/networking/instant-messengers/pidgin-plugins/purple-discord { };
