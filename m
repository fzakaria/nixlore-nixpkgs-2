From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.flask-wtf: 1.0.0 -> 1.0.1
Date: Fri, 11 Aug 2023 18:33:07 +0000
Message-ID: <248568.patch.f159bc4afbcf@nixpkgs.nixlore.dev>
In-Reply-To: <248568@nixpkgs.nixlore.dev>
References: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568/commits/f159bc4afbcf00a228d9e822a2dbd1cf82026ed7
X-GitHub-Login: arunabh98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also change attribute name from flask_wtf to flask-wtf.
---
 pkgs/applications/misc/archivy/default.nix    |   2 +-
 .../python-modules/apache-airflow/default.nix | 127 +++++-------------
 .../flask-appbuilder/default.nix              |   4 +-
 .../flask-mongoengine/default.nix             |   4 +-
 .../python-modules/flask-wtf/default.nix      |  33 ++++-
 pkgs/servers/calibre-web/default.nix          |   2 +-
 pkgs/top-level/python-packages.nix            |   2 +-
 7 files changed, 64 insertions(+), 110 deletions(-)

diff --git a/pkgs/applications/misc/archivy/default.nix b/pkgs/applications/misc/archivy/default.nix
index 2f07b6dbf959..d9d733d3626f 100644
--- a/pkgs/applications/misc/archivy/default.nix
+++ b/pkgs/applications/misc/archivy/default.nix
@@ -67,7 +67,7 @@ buildPythonApplication rec {
     elasticsearch
     flask-compress
     flask_login
-    flask_wtf
+    flask-wtf
     html2text
     python-dotenv
     python-frontmatter
diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
index 677ab4a2306d..9a3bb02a5c44 100644
--- a/pkgs/development/python-modules/apache-airflow/default.nix
+++ b/pkgs/development/python-modules/apache-airflow/default.nix
@@ -11,20 +11,15 @@
 , cattrs
 , clickclick
 , colorlog
-, configupdater
-, connexion
-, cron-descriptor
 , croniter
 , cryptography
 , dataclasses
-, deprecated
 , dill
 , flask
 , flask_login
+, flask-wtf
 , flask-appbuilder
 , flask-caching
-, flask-session
-, flask_wtf
 , GitPython
 , graphviz
 , gunicorn
@@ -37,16 +32,13 @@
 , jinja2
 , jsonschema
 , lazy-object-proxy
-, linkify-it-py
 , lockfile
 , markdown
 , markupsafe
 , marshmallow-oneofschema
-, mdit-py-plugins
 , numpy
 , openapi-spec-validator
 , pandas
-, pathspec
 , pendulum
 , psutil
 , pygments
@@ -66,27 +58,20 @@
 , tabulate
 , tenacity
 , termcolor
-, typing-extensions
 , unicodecsv
 , werkzeug
 , pytestCheckHook
 , freezegun
 , mkYarnPackage
-, writeScript
-
-# Extra airflow providers to enable
-, enabledProviders ? []
 }:
 let
-  version = "2.4.1";
+  version = "2.2.4";
 
   airflow-src = fetchFromGitHub rec {
     owner = "apache";
     repo = "airflow";
-    rev = "refs/tags/${version}";
-    # Required because the GitHub archive tarballs don't appear to include tests
-    leaveDotGit = true;
-    sha256 = "sha256-HpPL/ocV7hRhYXsjfXMYvlP83Vh15kXyjBgubsaqaE8=";
+    rev = version;
+    sha256 = "sha256-JCcEgCq1sB8lBaeJy7QQbWU00sGAh5vUmJAptF8M9qo=";
   };
 
   # airflow bundles a web interface, which is built using webpack by an undocumented shell script in airflow's source tree.
@@ -102,12 +87,6 @@ let
 
     distPhase = "true";
 
-    # The webpack license plugin tries to create /licenses when given the
-    # original relative path
-    postPatch = ''
-      sed -i 's!../../../../licenses/LICENSES-ui.txt!licenses/LICENSES-ui.txt!' webpack.config.js
-    '';
-
     configurePhase = ''
       cp -r $node_modules node_modules
     '';
@@ -123,13 +102,6 @@ let
     '';
   };
 
-  # Import generated file with metadata for provider dependencies and imports.
-  # Enable additional providers using enabledProviders above.
-  providers = import ./providers.nix;
-  getProviderDeps = provider: map (dep: python.pkgs.${dep}) providers.${provider}.deps;
-  getProviderImports = provider: providers.${provider}.imports;
-  providerDependencies = lib.concatMap getProviderDeps enabledProviders;
-  providerImports = lib.concatMap getProviderImports enabledProviders;
 in
 buildPythonPackage rec {
   pname = "apache-airflow";
@@ -147,19 +119,14 @@ buildPythonPackage rec {
     cattrs
     clickclick
     colorlog
-    configupdater
-    connexion
-    cron-descriptor
     croniter
     cryptography
-    deprecated
     dill
     flask
     flask-appbuilder
     flask-caching
-    flask-session
-    flask_wtf
     flask_login
+    flask-wtf
     GitPython
     graphviz
     gunicorn
@@ -171,16 +138,13 @@ buildPythonPackage rec {
     jinja2
     jsonschema
     lazy-object-proxy
-    linkify-it-py
     lockfile
     markdown
     markupsafe
     marshmallow-oneofschema
-    mdit-py-plugins
     numpy
     openapi-spec-validator
     pandas
-    pathspec
     pendulum
     psutil
     pygments
@@ -199,14 +163,13 @@ buildPythonPackage rec {
     tabulate
     tenacity
     termcolor
-    typing-extensions
     unicodecsv
     werkzeug
   ] ++ lib.optionals (pythonOlder "3.7") [
     dataclasses
   ] ++ lib.optionals (pythonOlder "3.9") [
     importlib-metadata
-  ] ++ providerDependencies;
+  ];
 
   buildInputs = [
     airflow-frontend
@@ -217,15 +180,29 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # By default, source code of providers is included but unusable due to missing
-  # transitive dependencies. To enable a provider, add it to extraProviders
-  # above
   INSTALL_PROVIDERS_FROM_SOURCES = "true";
 
   postPatch = ''
     substituteInPlace setup.cfg \
-      --replace "colorlog>=4.0.2, <5.0" "colorlog" \
-      --replace "pathspec~=0.9.0" "pathspec"
+      --replace "attrs>=20.0, <21.0" "attrs" \
+      --replace "cattrs~=1.1, <1.7.0" "cattrs" \
+      --replace "colorlog>=4.0.2, <6.0" "colorlog" \
+      --replace "croniter>=0.3.17, <1.1" "croniter" \
+      --replace "docutils<0.17" "docutils" \
+      --replace "flask-login>=0.3, <0.5" "flask-login" \
+      --replace "flask-wtf>=0.14.3, <0.15" "flask-wtf" \
+      --replace "flask>=1.1.0, <2.0" "flask" \
+      --replace "importlib_resources~=1.4" "importlib_resources" \
+      --replace "itsdangerous>=1.1.0, <2.0" "itsdangerous" \
+      --replace "markupsafe>=1.1.1, <2.0" "markupsafe" \
+      --replace "pyjwt<2" "pyjwt" \
+      --replace "python-slugify>=3.0.0,<5.0" "python-slugify" \
+      --replace "sqlalchemy_jsonfield~=1.0" "sqlalchemy-jsonfield" \
+      --replace "tenacity~=6.2.0" "tenacity" \
+      --replace "werkzeug~=1.0, >=1.0.1" "werkzeug"
+
+    substituteInPlace tests/core/test_core.py \
+      --replace "/bin/bash" "${stdenv.shell}"
   '' + lib.optionalString stdenv.isDarwin ''
     # Fix failing test on Hydra
     substituteInPlace airflow/utils/db.py \
@@ -237,17 +214,8 @@ buildPythonPackage rec {
     "--prefix PYTHONPATH : $PYTHONPATH"
   ];
 
-  postInstall = ''
-    cp -rv ${airflow-frontend}/static/dist $out/lib/${python.libPrefix}/site-packages/airflow/www/static
-    # Needed for pythonImportsCheck below
-    export HOME=$(mktemp -d)
-  '';
-
-  pythonImportsCheck = [
-    "airflow"
-  ] ++ providerImports;
-
   preCheck = ''
+    export HOME=$(mktemp -d)
     export AIRFLOW_HOME=$HOME
     export AIRFLOW__CORE__UNIT_TEST_MODE=True
     export AIRFLOW_DB="$HOME/airflow.db"
@@ -266,49 +234,16 @@ buildPythonPackage rec {
     "bash_operator_kill" # psutil.AccessDenied
   ];
 
-  # Updates yarn.lock and package.json
-  passthru.updateScript = writeScript "update.sh" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p common-updater-scripts curl pcre "python3.withPackages (ps: with ps; [ pyyaml ])" yarn2nix
-
-    set -euo pipefail
-
-    # Get new version
-    new_version="$(curl -s https://airflow.apache.org/docs/apache-airflow/stable/release_notes.html |
-      pcregrep -o1 'Airflow ([0-9.]+).' | head -1)"
-    update-source-version ${pname} "$new_version"
-
-    # Update frontend
-    cd ./pkgs/development/python-modules/apache-airflow
-    curl -O https://raw.githubusercontent.com/apache/airflow/$new_version/airflow/www/yarn.lock
-    curl -O https://raw.githubusercontent.com/apache/airflow/$new_version/airflow/www/package.json
-    # Note: for 2.3.4 a manual change was needed to get a fully resolved URL for
-    # caniuse-lite@1.0.30001312 (with the sha after the #). The error from yarn
-    # was 'Can't make a request in offline mode' from yarn. Corrected install by
-    # manually running yarn add caniuse-lite@1.0.30001312 and copying the
-    # requisite section from the generated yarn.lock.
-    yarn2nix > yarn.nix
-
-    # update provider dependencies
-    ./update-providers.py
+  postInstall = ''
+    cp -rv ${airflow-frontend}/static/dist $out/lib/${python.libPrefix}/site-packages/airflow/www/static
   '';
 
-  # Note on testing the web UI:
-  # You can (manually) test the web UI as follows:
-  #
-  #   nix shell .#python3Packages.apache-airflow
-  #   airflow db init
-  #   airflow reset -y # WARNING: this will wipe any existing db state you might have!
-  #   airflow standalone
-  #
-  # Then navigate to the localhost URL using the credentials printed, try
-  # triggering the 'example_bash_operator' and 'example_bash_operator' DAGs and
-  # see if they report success.
-
   meta = with lib; {
     description = "Programmatically author, schedule and monitor data pipelines";
     homepage = "https://airflow.apache.org/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ bhipple gbpdt ingenieroariel ];
+    maintainers = with maintainers; [ bhipple costrouc ingenieroariel ];
+    # requires extremely outdated versions of multiple dependencies
+    broken = true;
   };
 }
diff --git a/pkgs/development/python-modules/flask-appbuilder/default.nix b/pkgs/development/python-modules/flask-appbuilder/default.nix
index e3ab440a6ed7..20d4a512e078 100644
--- a/pkgs/development/python-modules/flask-appbuilder/default.nix
+++ b/pkgs/development/python-modules/flask-appbuilder/default.nix
@@ -11,7 +11,7 @@
 , flask_login
 , flask-openid
 , flask_sqlalchemy
-, flask_wtf
+, flask-wtf
 , flask-jwt-extended
 , jsonschema
 , marshmallow
@@ -63,7 +63,7 @@ buildPythonPackage rec {
     flask_login
     flask-openid
     flask_sqlalchemy
-    flask_wtf
+    flask-wtf
     flask-jwt-extended
     jsonschema
     marshmallow
diff --git a/pkgs/development/python-modules/flask-mongoengine/default.nix b/pkgs/development/python-modules/flask-mongoengine/default.nix
index f7cb7224dc54..ee05ff420333 100644
--- a/pkgs/development/python-modules/flask-mongoengine/default.nix
+++ b/pkgs/development/python-modules/flask-mongoengine/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , flask
-, flask_wtf
+, flask-wtf
 , mongoengine
 , six
 , nose
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     email_validator
     flask
-    flask_wtf
+    flask-wtf
     mongoengine
     six
   ];
diff --git a/pkgs/development/python-modules/flask-wtf/default.nix b/pkgs/development/python-modules/flask-wtf/default.nix
index 2c7dd221e921..fcfa4835be7c 100644
--- a/pkgs/development/python-modules/flask-wtf/default.nix
+++ b/pkgs/development/python-modules/flask-wtf/default.nix
@@ -1,17 +1,36 @@
-{ lib, fetchPypi, buildPythonPackage, flask, wtforms, nose }:
+{ lib
+, fetchPypi
+, buildPythonPackage
+, flask
+, itsdangerous
+, wtforms
+, email_validator
+, pytestCheckHook
+}:
 
 buildPythonPackage rec {
-  pname = "Flask-WTF";
-  version = "1.0.0";
+  pname = "flask-wtf";
+  version = "1.0.1";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "872fbb17b5888bfc734edbdcf45bc08fb365ca39f69d25dc752465a455517b28";
+    pname = "Flask-WTF";
+    inherit version;
+    sha256 = "34fe5c6fee0f69b50e30f81a3b7ea16aa1492a771fe9ad0974d164610c09a6c9";
   };
 
-  propagatedBuildInputs = [ flask wtforms nose ];
+  propagatedBuildInputs = [
+    flask
+    itsdangerous
+    wtforms
+  ];
 
-  doCheck = false; # requires external service
+  passthru.optional-dependencies = {
+    email = [ email_validator ];
+  };
+
+  checkInputs = [
+    pytestCheckHook
+  ];
 
   meta = with lib; {
     description = "Simple integration of Flask and WTForms.";
diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
index 675230478f91..20e0e8f1383e 100644
--- a/pkgs/servers/calibre-web/default.nix
+++ b/pkgs/servers/calibre-web/default.nix
@@ -22,7 +22,7 @@ python3.pkgs.buildPythonApplication rec {
     flask-babel
     flask_login
     flask_principal
-    flask_wtf
+    flask-wtf
     iso-639
     lxml
     pypdf3
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aba3ea25fa2b..e82649bf9add 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3033,7 +3033,7 @@ in {
 
   flask-versioned = callPackage ../development/python-modules/flask-versioned { };
 
-  flask_wtf = callPackage ../development/python-modules/flask-wtf { };
+  flask-wtf = callPackage ../development/python-modules/flask-wtf { };
 
   flatbuffers = callPackage ../development/python-modules/flatbuffers {
     inherit (pkgs) flatbuffers;
