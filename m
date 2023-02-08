From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] bulk add the rest of the deps
Date: Wed, 08 Feb 2023 01:38:37 +0000
Message-ID: <215228.patch.31a85cd99058@nixpkgs.nixlore.dev>
In-Reply-To: <215228@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228/commits/31a85cd9905899da5e3f6bbca6422acac4bcde2a
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am going to set this project asside for a bit..
---
 .../python-modules/HPI/default.nix            | 68 ++++++++++++++++---
 .../python-modules/browserexport/default.nix  | 57 ++++++++++++++++
 .../python-modules/cachew/default.nix         | 50 +++++++++++---
 .../python-modules/goodrexport/default.nix    | 46 +++++++++++++
 .../google-takeout-parser/default.nix         | 60 ++++++++++++++++
 .../python-modules/patchy/default.nix         | 36 ++++++++++
 .../python-modules/pdfannots/default.nix      | 50 ++++++++++++++
 .../python-modules/pinbexport/default.nix     | 46 +++++++++++++
 .../python-modules/promnesia/default.nix      |  4 +-
 .../python-modules/pytest-reraise/default.nix | 42 ++++++++++++
 .../python-modules/sqlite_backup/default.nix  | 55 +++++++++++++++
 pkgs/top-level/python-packages.nix            | 18 ++++-
 12 files changed, 512 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/development/python-modules/browserexport/default.nix
 create mode 100644 pkgs/development/python-modules/goodrexport/default.nix
 create mode 100644 pkgs/development/python-modules/google-takeout-parser/default.nix
 create mode 100644 pkgs/development/python-modules/patchy/default.nix
 create mode 100644 pkgs/development/python-modules/pdfannots/default.nix
 create mode 100644 pkgs/development/python-modules/pinbexport/default.nix
 create mode 100644 pkgs/development/python-modules/pytest-reraise/default.nix
 create mode 100644 pkgs/development/python-modules/sqlite_backup/default.nix

diff --git a/pkgs/development/python-modules/HPI/default.nix b/pkgs/development/python-modules/HPI/default.nix
index cb25c79f480b..61a27d2a2a4f 100644
--- a/pkgs/development/python-modules/HPI/default.nix
+++ b/pkgs/development/python-modules/HPI/default.nix
@@ -1,5 +1,5 @@
 { buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , lib
 , appdirs
 , click
@@ -9,33 +9,85 @@
 , more-itertools
 , mypy
 , orjson
+, pytestCheckHook
 , pandas
 , pytz
 , setuptools-scm
+, python3
+
+, cachew
+, orgparse
+, influxdb
+, geopy
+, pillow
+, simplejson
+, browserexport
+, gpxpy
+, pdfannots
+, google-takeout-parser
+, GitPython
+, pinbexport
+, goodrexport
 }:
 
 buildPythonPackage rec {
   pname = "HPI";
-  version = "0.0.20200417";
+  version = "0.3.20230207";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-cozMmfBF7D1qCZFjf48wRQaeN4MhdHAAxS8tGp/krK8=";
+  src = fetchFromGitHub {
+    owner = "karlicoss";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-+7jy+JmCHw1Fqtn0DGlSO+XirBEKZHqA+9+Rm8ZaDbQ=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [
+    cachew
+    geopy
+    influxdb
+    orgparse
+    pillow
+    pytestCheckHook
+    simplejson
+    browserexport
+    lxml
+    mypy
+    pandas
+  ];
 
   propagatedBuildInputs = [
     appdirs
     click
     decorator
     logzero
-    lxml
     more-itertools
     mypy
     orjson
-    pandas
     pytz
+    pdfannots
+    gpxpy
+    google-takeout-parser
+    GitPython
+    pinbexport
+    goodrexport
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  # /nix/store/iysjd0sb3pc1rakncazfm023n3ga95x2-python3-3.9.16/lib/python3.9/importlib/__init__.py:127
+  doCheck = false;
+
+  makeWrapperArgs = [
+    "--prefix PYTHONPATH : ${python3.pkgs.makePythonPath propagatedBuildInputs}"
+    "--prefix PYTHONPATH : $out/lib/${python3.libPrefix}/site-packages"
   ];
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/browserexport/default.nix b/pkgs/development/python-modules/browserexport/default.nix
new file mode 100644
index 000000000000..66c63b3c6e2f
--- /dev/null
+++ b/pkgs/development/python-modules/browserexport/default.nix
@@ -0,0 +1,57 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, pytestCheckHook
+, setuptools-scm
+, click
+, logzero
+, ipython
+, mypy
+, flake8
+, sqlite-backup
+}:
+
+buildPythonPackage rec {
+  pname = "browserexport";
+  version = "0.2.9";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "seanbreckenridge";
+    repo = pname;
+    rev = "9b8413f239ce0d152bc6766c1bd12a8afc7aea80";
+    hash = "sha256-jzXczP1ZqPYzUXFV11zEyfWuQUildXmuYfDh3C+otSc=";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    logzero
+    click
+    ipython
+    sqlite-backup
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    flake8
+    mypy
+  ];
+
+  doCheck = true;
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  meta = with lib; {
+    description = "Transparent and persistent cache/serialization powered by type hints";
+    homepage = "https://github.com/karlicoss/cachew";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/development/python-modules/cachew/default.nix b/pkgs/development/python-modules/cachew/default.nix
index 680ce827edc9..dbeaf055c5d3 100644
--- a/pkgs/development/python-modules/cachew/default.nix
+++ b/pkgs/development/python-modules/cachew/default.nix
@@ -1,23 +1,55 @@
-{ buildPythonPackage, fetchPypi, lib, appdirs, sqlalchemy, setuptools-scm }:
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, appdirs
+, more-itertools
+, patchy
+, pytestCheckHook
+, pytz
+, setuptools-scm
+, sqlalchemy
+, sqlite
+}:
 
 buildPythonPackage rec {
   pname = "cachew";
   version = "0.11.0";
+  format = "setuptools";
 
-  nativeBuildInputs = [ setuptools-scm ];
+  src = fetchFromGitHub {
+    owner = "karlicoss";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-R268+zhf7MnIF5YTW+/zkdzEa6k4ZDk7upxA7yK05cA=";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [ appdirs sqlalchemy ];
+  propagatedBuildInputs = [
+    appdirs
+    sqlalchemy
+  ];
+
+  checkInputs = [
+    more-itertools
+    patchy
+    pytestCheckHook
+    pytz
+  ];
 
   doCheck = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-4qjgvffInKRpKST9xbwwC2+m8h3ups0ZePyJLUU+KhA=";
-  };
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export PATH=$PATH:${sqlite}/bin
+  '';
 
   meta = with lib; {
-    description =
-      "Transparent and persistent cache/serialization powered by type hints";
+    description = "Transparent and persistent cache/serialization powered by type hints";
     homepage = "https://github.com/karlicoss/cachew";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ qbit ];
diff --git a/pkgs/development/python-modules/goodrexport/default.nix b/pkgs/development/python-modules/goodrexport/default.nix
new file mode 100644
index 000000000000..85585d727af1
--- /dev/null
+++ b/pkgs/development/python-modules/goodrexport/default.nix
@@ -0,0 +1,46 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, pytestCheckHook
+, setuptools-scm
+, lxml
+}:
+
+buildPythonPackage rec {
+  pname = "goodrexport";
+  version = "2021-03-26";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "karlicoss";
+    repo = pname;
+    rev = "10d8cc86a121b9c1e99bb0b27a1bdd18c16ce270";
+    hash = "sha256-R2u8ud2r8zCaOlhjK1XQ1KPjnrFHTPZNeUnw2wKLdD0=";
+    fetchSubmodules = true;
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    lxml
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  meta = with lib; {
+    description = "Goodreads data export";
+    homepage = "https://github.com/karlicoss/goodrexport";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/development/python-modules/google-takeout-parser/default.nix b/pkgs/development/python-modules/google-takeout-parser/default.nix
new file mode 100644
index 000000000000..c2cc29a03417
--- /dev/null
+++ b/pkgs/development/python-modules/google-takeout-parser/default.nix
@@ -0,0 +1,60 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, pytestCheckHook
+, setuptools-scm
+, click
+, logzero
+, lxml
+, beautifulsoup4
+, cachew
+, pytz
+, ipython
+, platformdirs
+}:
+
+buildPythonPackage rec {
+  pname = "google-takeout-parser";
+  version = "2023-02-01";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "seanbreckenridge";
+    repo = "google_takeout_parser";
+    rev = "c4ce0fd4862605b6ddc1e7f71b845102f7589e20";
+    hash = "sha256-PurQ1MCwMGl39Y/mX4BLXC9y/Rjj2JssuMCgGOBlsJQ=";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    logzero
+    click
+    ipython
+    lxml
+    beautifulsoup4
+    cachew
+    pytz
+    ipython
+    platformdirs
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  meta = with lib; {
+    description = "Parses data out of your Google Takeout";
+    homepage = "https://github.com/seanbreckenridge/google_takeout_parser";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/development/python-modules/patchy/default.nix b/pkgs/development/python-modules/patchy/default.nix
new file mode 100644
index 000000000000..70baacaaeca4
--- /dev/null
+++ b/pkgs/development/python-modules/patchy/default.nix
@@ -0,0 +1,36 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, pytestCheckHook
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "patchy";
+  version = "2.6.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "adamchainz";
+    repo = pname;
+    rev = version;
+    hash = "sha256-fQ4nOLpZ0XKN3W1PyhtoCgaSEiTVzrxCvYEoreZEtcQ=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Patch the inner source of python functions at runtime.";
+    homepage = "https://github.com/adamchainz/patchy";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/development/python-modules/pdfannots/default.nix b/pkgs/development/python-modules/pdfannots/default.nix
new file mode 100644
index 000000000000..38a57e25adef
--- /dev/null
+++ b/pkgs/development/python-modules/pdfannots/default.nix
@@ -0,0 +1,50 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, pytestCheckHook
+, setuptools-scm
+, pdfminer-six
+}:
+
+buildPythonPackage rec {
+  pname = "pdfannots";
+  version = "0.3";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "0xabu";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-VG8pECjDHxAA5+pGRgb6dmyPMoRxZm91Yay3bq4FlBM=";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    pdfminer-six
+  ];
+
+  # TODO: Is this not needed?
+  #checkInputs = [
+  #  pytestCheckHook
+  #];
+
+  pyttestFlagsArray = [
+    "tests.py"
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  meta = with lib; {
+    description = "Extracts and formats text annotations from PDFs";
+    homepage = "https://github.com/9xabu/pdfnotes";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/development/python-modules/pinbexport/default.nix b/pkgs/development/python-modules/pinbexport/default.nix
new file mode 100644
index 000000000000..e628315eefc9
--- /dev/null
+++ b/pkgs/development/python-modules/pinbexport/default.nix
@@ -0,0 +1,46 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, pytestCheckHook
+, setuptools-scm
+, pytz
+}:
+
+buildPythonPackage rec {
+  pname = "pinbexport";
+  version = "2022-05-14";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "karlicoss";
+    repo = pname;
+    rev = "f161f9fbb51bf8f907252d971435b5085e25ff13";
+    hash = "sha256-TiGjNHpKtykKxfH6/m/B2kxeDLvO+sAphkOiYzoej8c=";
+    fetchSubmodules = true;
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    pytz
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  meta = with lib; {
+    description = "Export your bookmarks from Pinboard";
+    homepage = "https://github.com/karlicoss/pinbexport";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/development/python-modules/promnesia/default.nix b/pkgs/development/python-modules/promnesia/default.nix
index 5145bb7ad3cb..c3cc094a6989 100644
--- a/pkgs/development/python-modules/promnesia/default.nix
+++ b/pkgs/development/python-modules/promnesia/default.nix
@@ -4,7 +4,7 @@
 , beautifulsoup4
 , cachew
 , fastapi
-, HPI
+, hpi
 , httptools
 , logzero
 , lxml
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     beautifulsoup4
     cachew
     fastapi
-    HPI
+    hpi
     httptools
     logzero
     lxml
diff --git a/pkgs/development/python-modules/pytest-reraise/default.nix b/pkgs/development/python-modules/pytest-reraise/default.nix
new file mode 100644
index 000000000000..f09fd7f2b6f6
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-reraise/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, poetry-core
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-reraise";
+  version = "2.1.2";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "bjoluc";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-mgNKoZ+2sinArTZhSwhLxzBTb4QfiT1LWBs7w5MHXWA=";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pytest_reraise" ];
+
+  checkInputs = [
+    poetry-core
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "poetry.masonry.api" "poetry.core.masonry.api"
+  '';
+
+
+  meta = with lib; {
+    description = "";
+    homepage = "";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/development/python-modules/sqlite_backup/default.nix b/pkgs/development/python-modules/sqlite_backup/default.nix
new file mode 100644
index 000000000000..680a7cac7cef
--- /dev/null
+++ b/pkgs/development/python-modules/sqlite_backup/default.nix
@@ -0,0 +1,55 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, pytestCheckHook
+, setuptools-scm
+, click
+, logzero
+, mypy
+, flake8
+, pytest-reraise
+}:
+
+buildPythonPackage rec {
+  pname = "sqlite_backup";
+  version = "0.1.6";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "seanbreckenridge";
+    repo = pname;
+    rev = "2e12f471676bc43dcc8bff68f579f3c25cfed4d9";
+    hash = "sha256-BlH0tCriieR1vwmBA+MFVkf6PmGsPXt6G8aIj7Y1SsU=";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    logzero
+    click
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    flake8
+    mypy
+    pytest-reraise
+  ];
+
+  doCheck = true;
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  meta = with lib; {
+    description = "";
+    homepage = "";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 09a3046fbf71..ba49d01eabcd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1435,6 +1435,8 @@ self: super: with self; {
 
   browser-cookie3 = callPackage ../development/python-modules/browser-cookie3 { };
 
+  browserexport = callPackage ../development/python-modules/browserexport { };
+
   brunt = callPackage ../development/python-modules/brunt { };
 
   bsddb3 = callPackage ../development/python-modules/bsddb3 { };
@@ -3886,6 +3888,8 @@ self: super: with self; {
 
   goocalendar = callPackage ../development/python-modules/goocalendar { };
 
+  goodrexport = callPackage ../development/python-modules/goodrexport { };
+
   goodwe = callPackage ../development/python-modules/goodwe { };
 
   google-api-core = callPackage ../development/python-modules/google-api-core { };
@@ -4014,6 +4018,8 @@ self: super: with self; {
 
   google-resumable-media = callPackage ../development/python-modules/google-resumable-media { };
 
+  google-takeout-parser = callPackage ../development/python-modules/google-takeout-parser { };
+
   googletrans = callPackage ../development/python-modules/googletrans { };
 
   gorilla = callPackage ../development/python-modules/gorilla { };
@@ -4378,7 +4384,7 @@ self: super: with self; {
 
   hpccm = callPackage ../development/python-modules/hpccm { };
 
-  HPI = callPackage ../development/python-modules/HPI { };
+  hpi = callPackage ../development/python-modules/HPI { };
 
   hs-dbus-signature = callPackage ../development/python-modules/hs-dbus-signature { };
 
@@ -6920,6 +6926,8 @@ self: super: with self; {
 
   patch-ng = callPackage ../development/python-modules/patch-ng { };
 
+  patchy = callPackage ../development/python-modules/patchy { };
+
   path = callPackage ../development/python-modules/path { };
 
   path-and-address = callPackage ../development/python-modules/path-and-address { };
@@ -6966,6 +6974,8 @@ self: super: with self; {
 
   pdf2image = callPackage ../development/python-modules/pdf2image { };
 
+  pdfannots = callPackage ../development/python-modules/pdfannots { };
+
   pdfkit = callPackage ../development/python-modules/pdfkit { };
 
   pdfminer-six = callPackage ../development/python-modules/pdfminer-six { };
@@ -7146,6 +7156,8 @@ self: super: with self; {
 
   pims = callPackage ../development/python-modules/pims { };
 
+  pinbexport = callPackage ../development/python-modules/pinbexport { };
+
   pinboard = callPackage ../development/python-modules/pinboard { };
 
   pinocchio = toPythonModule (pkgs.pinocchio.override {
@@ -9122,6 +9134,8 @@ self: super: with self; {
 
   pytest-remotedata = callPackage ../development/python-modules/pytest-remotedata { };
 
+  pytest-reraise = callPackage ../development/python-modules/pytest-reraise { };
+
   pytest-repeat = callPackage ../development/python-modules/pytest-repeat { };
 
   pytest-rerunfailures = callPackage ../development/python-modules/pytest-rerunfailures { };
@@ -10980,6 +10994,8 @@ self: super: with self; {
 
   sqlitedict = callPackage ../development/python-modules/sqlitedict { };
 
+  sqlite-backup = callPackage ../development/python-modules/sqlite_backup { };
+
   sqlite-fts4 = callPackage ../development/python-modules/sqlite-fts4 { };
 
   sqlite-utils = callPackage ../development/python-modules/sqlite-utils { };
