From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailman: drop
Date: Sun, 24 Apr 2022 01:40:05 +0000
Message-ID: <170035.patch.91748a6de267@nixpkgs.nixlore.dev>
In-Reply-To: <170035@nixpkgs.nixlore.dev>
References: <170035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170035/commits/91748a6de267712e0d5c3b2ebff43d0cd231d666
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailman-hyperkitty/default.nix            | 53 -----------
 pkgs/servers/mail/mailman/default.nix         | 95 -------------------
 pkgs/servers/mail/mailman/hyperkitty.nix      | 92 ------------------
 pkgs/servers/mail/mailman/log-stderr.patch    | 13 ---
 pkgs/servers/mail/mailman/postorius.nix       | 28 ------
 pkgs/servers/mail/mailman/web.nix             | 44 ---------
 pkgs/servers/mail/mailman/wrapped.nix         | 20 ----
 pkgs/top-level/all-packages.nix               |  4 -
 pkgs/top-level/python-packages.nix            | 10 --
 9 files changed, 359 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mailman-hyperkitty/default.nix
 delete mode 100644 pkgs/servers/mail/mailman/default.nix
 delete mode 100644 pkgs/servers/mail/mailman/hyperkitty.nix
 delete mode 100644 pkgs/servers/mail/mailman/log-stderr.patch
 delete mode 100644 pkgs/servers/mail/mailman/postorius.nix
 delete mode 100644 pkgs/servers/mail/mailman/web.nix
 delete mode 100644 pkgs/servers/mail/mailman/wrapped.nix

diff --git a/pkgs/development/python-modules/mailman-hyperkitty/default.nix b/pkgs/development/python-modules/mailman-hyperkitty/default.nix
deleted file mode 100644
index 117ec4fb4361..000000000000
--- a/pkgs/development/python-modules/mailman-hyperkitty/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, mailman
-, mock
-, nose2
-, python
-, pythonOlder
-, requests
-, zope_interface
-}:
-
-buildPythonPackage rec {
-  pname = "mailman-hyperkitty";
-  version = "1.2.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.9";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-EQBx1KX3z/Wv3QAHOi+s/ihLOjpiupIQBYyE6IPbJto=";
-  };
-
-  propagatedBuildInputs = [
-    mailman
-    requests
-    zope_interface
-  ];
-
-  checkInputs = [
-    mock
-    nose2
-  ];
-
-  checkPhase = ''
-    ${python.interpreter} -m nose2 -v
-  '';
-
-  # There is an AssertionError
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "mailman_hyperkitty"
-  ];
-
-  meta = with lib; {
-    description = "Mailman archiver plugin for HyperKitty";
-    homepage = "https://gitlab.com/mailman/mailman-hyperkitty";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ globin qyliss ];
-  };
-}
diff --git a/pkgs/servers/mail/mailman/default.nix b/pkgs/servers/mail/mailman/default.nix
deleted file mode 100644
index f5632df79491..000000000000
--- a/pkgs/servers/mail/mailman/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, fetchpatch, pythonOlder, python3, postfix, lynx
-}:
-
-let
-  # Mailman does not support sqlalchemy >= 1.4 https://gitlab.com/mailman/mailman/-/issues/845
-  pythonOverride = python3.override {
-    packageOverrides = self: super: {
-      alembic = super.alembic.overridePythonAttrs (oldAttrs:  {
-        # does not find tests
-        doCheck = false;
-      });
-      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {
-        version = "1.3.24";
-        src = oldAttrs.src.override {
-          inherit version;
-          hash = "sha256-67t3fL+TEjWbiXv4G6ANrg9ctp+6KhgmXcwYpvXvdRk=";
-        };
-        # does not find tests
-        doCheck = false;
-      });
-    };
-  };
-in
-
-buildPythonPackage rec {
-  pname = "mailman";
-  version = "3.3.5";
-  disabled = pythonOlder "3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "12mgxs1ndhdjjkydx48b95na9k9h0disfqgrr6wxx7vda6dqvcwz";
-  };
-
-  propagatedBuildInputs = with pythonOverride.pkgs; [
-    aiosmtpd
-    alembic
-    authheaders
-    click
-    dnspython
-    falcon
-    flufl_bounce
-    flufl_i18n
-    flufl_lock
-    gunicorn
-    importlib-resources
-    lazr_config
-    passlib
-    requests
-    sqlalchemy
-    zope_component
-    zope_configuration
-  ];
-
-  patches = [
-    (fetchpatch {
-      url = "https://gitlab.com/mailman/mailman/-/commit/4b206e2a5267a0e17f345fd7b2d957122ba57566.patch";
-      sha256 = "06axmrn74p81wvcki36c7gfj5fp5q15zxz2yl3lrvijic7hbs4n2";
-    })
-    (fetchpatch {
-      url = "https://gitlab.com/mailman/mailman/-/commit/9613154f3c04fa2383fbf017031ef263c291418d.patch";
-      sha256 = "0vyw87s857vfxbf7kihwb6w094xyxmxbi1bpdqi3ybjamjycp55r";
-    })
-    ./log-stderr.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "alembic>=1.6.2,<1.7" "alembic>=1.6.2"
-
-    substituteInPlace src/mailman/config/postfix.cfg \
-      --replace /usr/sbin/postmap ${postfix}/bin/postmap
-    substituteInPlace src/mailman/config/schema.cfg \
-      --replace /usr/bin/lynx ${lynx}/bin/lynx
-  '';
-
-  # Mailman assumes that those scripts in $out/bin are Python scripts. Wrapping
-  # them in shell code breaks this assumption. Use the wrapped version (see
-  # wrapped.nix) if you need the CLI (rather than the Python library).
-  #
-  # This gives a properly wrapped 'mailman' command plus an interpreter that
-  # has all the necessary search paths to execute unwrapped 'master' and
-  # 'runner' scripts.
-  dontWrapPythonPrograms = true;
-
-  # requires flufl.testing, which the upstream has archived
-  doCheck = false;
-
-  meta = {
-    homepage = "https://www.gnu.org/software/mailman/";
-    description = "Free software for managing electronic mail discussion and newsletter lists";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ qyliss ];
-  };
-}
diff --git a/pkgs/servers/mail/mailman/hyperkitty.nix b/pkgs/servers/mail/mailman/hyperkitty.nix
deleted file mode 100644
index d1e4581789e0..000000000000
--- a/pkgs/servers/mail/mailman/hyperkitty.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pythonOlder
-
-# dependencies
-, defusedxml
-, django
-, django-gravatar2
-, django-haystack
-, django-mailman3
-, django-paintstore
-, django-q
-, django_compressor
-, django-extensions
-, djangorestframework
-, flufl_lock
-, mistune_2_0
-, networkx
-, psycopg2
-, python-dateutil
-, robot-detection
-
-# tests
-, beautifulsoup4
-, elasticsearch
-, mock
-, whoosh
-}:
-
-buildPythonPackage rec {
-  pname = "HyperKitty";
-  # Note: Mailman core must be on the latest version before upgrading HyperKitty.
-  # See: https://gitlab.com/mailman/postorius/-/issues/516#note_544571309
-  version = "1.3.5";
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-gmkiK8pIHfubbbxNdm/D6L2o722FptxYgINYdIUOn4Y=";
-  };
-
-  postPatch = ''
-    # isort is a development dependency
-    sed -i '/isort/d' setup.py
-    # Fix mistune imports for mistune >= 2.0.0
-    # https://gitlab.com/mailman/hyperkitty/-/merge_requests/379
-    sed -i 's/mistune.scanner/mistune.util/' hyperkitty/lib/renderer.py
-  '';
-
-  propagatedBuildInputs = [
-    django
-    django-gravatar2
-    django-haystack
-    django-mailman3
-    django-q
-    django_compressor
-    django-extensions
-    djangorestframework
-    flufl_lock
-    mistune_2_0
-    networkx
-    psycopg2
-    python-dateutil
-    robot-detection
-  ];
-
-  # Some of these are optional runtime dependencies that are not
-  # listed as dependencies in setup.py.  To use these, they should be
-  # dependencies of the Django Python environment, but not of
-  # HyperKitty so they're not included for people who don't need them.
-  checkInputs = [
-    beautifulsoup4
-    elasticsearch
-    mock
-    whoosh
-  ];
-
-  checkPhase = ''
-    cd $NIX_BUILD_TOP/$sourceRoot
-    PYTHONPATH=.:$PYTHONPATH python example_project/manage.py test \
-      --settings=hyperkitty.tests.settings_test hyperkitty
-  '';
-
-  meta = {
-    homepage = "https://www.gnu.org/software/mailman/";
-    description = "Archiver for GNU Mailman v3";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ globin qyliss ];
-  };
-}
diff --git a/pkgs/servers/mail/mailman/log-stderr.patch b/pkgs/servers/mail/mailman/log-stderr.patch
deleted file mode 100644
index 2edbe1f18313..000000000000
--- a/pkgs/servers/mail/mailman/log-stderr.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/mailman/core/logging.py b/src/mailman/core/logging.py
-index f8f87279f..7ff13b003 100644
---- a/src/mailman/core/logging.py
-+++ b/src/mailman/core/logging.py
-@@ -142,6 +142,8 @@ def _init_logger(propagate, sub_name, log, logger_config):
-         address, facility = _get_syslog_params(logger_config)
-         handler = logging.handlers.SysLogHandler(
-             address=address, facility=facility)
-+    elif logger_config.handler == 'stderr':
-+        handler = logging.StreamHandler(sys.stderr)
-     else:
-         path_str = logger_config.path
-         path_abs = os.path.normpath(os.path.join(config.LOG_DIR, path_str))
diff --git a/pkgs/servers/mail/mailman/postorius.nix b/pkgs/servers/mail/mailman/postorius.nix
deleted file mode 100644
index 4022b6fe91c9..000000000000
--- a/pkgs/servers/mail/mailman/postorius.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, beautifulsoup4, vcrpy, mock
-, django-mailman3, mailmanclient, readme_renderer
-}:
-
-buildPythonPackage rec {
-  pname = "postorius";
-  # Note: Mailman core must be on the latest version before upgrading Postorious.
-  # See: https://gitlab.com/mailman/postorius/-/issues/516#note_544571309
-  version = "1.3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-KwzEU9IfcQ6YPZu3jPuFrd6ux/3e2pzoLfTrak/aGmg=";
-  };
-
-  propagatedBuildInputs = [ django-mailman3 readme_renderer ];
-  checkInputs = [ beautifulsoup4 vcrpy mock ];
-
-  # Tries to connect to database.
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://docs.mailman3.org/projects/postorius";
-    description = "Web-based user interface for managing GNU Mailman";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ globin qyliss ];
-  };
-}
diff --git a/pkgs/servers/mail/mailman/web.nix b/pkgs/servers/mail/mailman/web.nix
deleted file mode 100644
index adad9d219433..000000000000
--- a/pkgs/servers/mail/mailman/web.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ buildPythonPackage, lib, fetchPypi, pythonOlder
-, sassc, hyperkitty, postorius, whoosh, setuptools-scm
-}:
-
-buildPythonPackage rec {
-  pname = "mailman-web";
-  version = "0.0.5";
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-9pvs/VATAsMcGNrj58b/LifysEPTNhrAP57sfp4nX6Q=";
-  };
-
-  postPatch = ''
-    # Django is depended on transitively by hyperkitty and postorius,
-    # and mailman_web has overly restrictive version bounds on it, so
-    # let's remove it.
-    sed -i '/^[[:space:]]*django/Id' setup.cfg
-
-    # Upstream seems to mostly target installing on top of existing
-    # distributions, and uses a path appropriate for that, but we are
-    # a distribution, so use a state directory appropriate for a
-    # distro package.
-    substituteInPlace mailman_web/settings/base.py \
-        --replace /opt/mailman/web /var/lib/mailman-web
-  '';
-
-  nativeBuildInputs = [ setuptools-scm ];
-  propagatedBuildInputs = [ hyperkitty postorius whoosh ];
-
-  # Tries to check runtime configuration.
-  doCheck = false;
-
-  makeWrapperArgs = [
-    "--suffix PATH : ${lib.makeBinPath [ sassc ]}"
-  ];
-
-  meta = with lib; {
-    description = "Django project for Mailman 3 web interface";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ qyliss m1cr0man ];
-  };
-}
diff --git a/pkgs/servers/mail/mailman/wrapped.nix b/pkgs/servers/mail/mailman/wrapped.nix
deleted file mode 100644
index c244af10e783..000000000000
--- a/pkgs/servers/mail/mailman/wrapped.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ runCommand, lib, makeWrapper, python3
-, archivers ? [ python3.pkgs.mailman-hyperkitty ]
-}:
-
-let
-  inherit (python3.pkgs) makePythonPath mailman;
-in
-
-runCommand "${mailman.name}-wrapped" {
-  inherit (mailman) meta;
-  nativeBuildInputs = [ makeWrapper ];
-  passthru = mailman.passthru // { unwrapped = mailman; };
-} ''
-  mkdir -p "$out/bin"
-  cd "${mailman}/bin"
-  for exe in *; do
-    makeWrapper "${mailman}/bin/$exe" "$out/bin/$exe" \
-        --set PYTHONPATH ${makePythonPath ([ mailman ] ++ archivers)}
-  done
-''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c93ca619777d..9805b1719164 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21764,12 +21764,8 @@ with pkgs;
 
   mackerel-agent = callPackage ../servers/monitoring/mackerel-agent { };
 
-  mailman = callPackage ../servers/mail/mailman/wrapped.nix { };
-
   mailman-rss = callPackage ../tools/misc/mailman-rss { };
 
-  mailman-web = with python3.pkgs; toPythonApplication mailman-web;
-
   listadmin = callPackage ../applications/networking/listadmin {};
 
   maker-panel = callPackage ../tools/misc/maker-panel { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e2a37a9419cf..8b213cea0e95 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3939,8 +3939,6 @@ in {
 
   hyperion-py = callPackage ../development/python-modules/hyperion-py { };
 
-  hyperkitty = callPackage ../servers/mail/mailman/hyperkitty.nix { };
-
   hyperlink = callPackage ../development/python-modules/hyperlink { };
 
   hyperopt = callPackage ../development/python-modules/hyperopt { };
@@ -4980,14 +4978,8 @@ in {
 
   mailchimp = callPackage ../development/python-modules/mailchimp { };
 
-  mailman = callPackage ../servers/mail/mailman { };
-
   mailmanclient = callPackage ../development/python-modules/mailmanclient { };
 
-  mailman-hyperkitty = callPackage ../development/python-modules/mailman-hyperkitty { };
-
-  mailman-web = callPackage ../servers/mail/mailman/web.nix { };
-
   rtmixer = callPackage ../development/python-modules/rtmixer { };
 
   mail-parser = callPackage ../development/python-modules/mail-parser { };
@@ -6518,8 +6510,6 @@ in {
 
   poster3 = callPackage ../development/python-modules/poster3 { };
 
-  postorius = callPackage ../servers/mail/mailman/postorius.nix { };
-
   pot = callPackage ../development/python-modules/pot { };
 
   potentials = callPackage ../development/python-modules/potentials { };
