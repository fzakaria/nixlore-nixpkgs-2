From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] alot: application instead of python library
Date: Sun, 16 Jan 2022 06:39:22 +0000
Message-ID: <155185.patch.0225de5edec4@nixpkgs.nixlore.dev>
In-Reply-To: <155185@nixpkgs.nixlore.dev>
References: <155185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155185/commits/0225de5edec43776b0533e5a94a79d26cb565028
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also allows us to move notmuch2 out of python-packages.nix.
---
 .../networking/mailreaders/alot/default.nix   | 75 +++++++++++++++++++
 .../networking/mailreaders/alot/notmuch.nix   | 27 +++++++
 .../python-modules/alot/default.nix           | 71 ------------------
 pkgs/development/python-modules/notmuch/2.nix | 27 -------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  6 --
 6 files changed, 103 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/applications/networking/mailreaders/alot/default.nix
 create mode 100644 pkgs/applications/networking/mailreaders/alot/notmuch.nix
 delete mode 100644 pkgs/development/python-modules/alot/default.nix
 delete mode 100644 pkgs/development/python-modules/notmuch/2.nix

diff --git a/pkgs/applications/networking/mailreaders/alot/default.nix b/pkgs/applications/networking/mailreaders/alot/default.nix
new file mode 100644
index 000000000000..6de601348c3b
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/alot/default.nix
@@ -0,0 +1,75 @@
+{ lib, python3, fetchFromGitHub, file, gnupg, gawk, notmuch, procps, withManpage ? false
+}:
+
+with python3.pkgs;
+
+let
+  notmuch2 = callPackage ./notmuch.nix {
+    inherit notmuch;
+  };
+in buildPythonApplication rec {
+  pname = "alot";
+  version = "0.10";
+  outputs = [ "out" ] ++ lib.optional withManpage "man";
+
+  disabled = !isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "pazz";
+    repo = "alot";
+    rev = version;
+    sha256 = "sha256-1reAq8X9VwaaZDY5UfvcFzHDKd71J88CqJgH3+ANjis=";
+  };
+
+  postPatch = ''
+    substituteInPlace alot/settings/manager.py --replace /usr/share "$out/share"
+  '';
+
+  nativeBuildInputs = lib.optional withManpage sphinx;
+
+  propagatedBuildInputs = [
+    notmuch2
+    urwid
+    urwidtrees
+    twisted
+    python_magic
+    configobj
+    service-identity
+    file
+    gpgme
+  ];
+
+  postBuild = lib.optionalString withManpage "make -C docs man";
+
+  checkInputs = [ gawk future mock gnupg procps pytestCheckHook ];
+  # some twisted tests need internet access
+  disabledTests = [
+    "test_env_set"
+    "test_no_spawn_no_stdin_attached"
+  ];
+
+  postInstall = let
+    completionPython = python.withPackages (ps: [ ps.configobj ]);
+  in lib.optionalString withManpage ''
+    mkdir -p $out/man
+    cp -r docs/build/man $out/man
+  ''
+  + ''
+    mkdir -p $out/share/{applications,alot}
+    cp -r extra/themes $out/share/alot
+
+    substituteInPlace extra/completion/alot-completion.zsh \
+      --replace "python3" "${completionPython.interpreter}"
+    install -D extra/completion/alot-completion.zsh $out/share/zsh/site-functions/_alot
+
+    sed "s,/usr/bin,$out/bin,g" extra/alot.desktop > $out/share/applications/alot.desktop
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/pazz/alot";
+    description = "Terminal MUA using notmuch mail";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ milibopp ];
+  };
+}
diff --git a/pkgs/applications/networking/mailreaders/alot/notmuch.nix b/pkgs/applications/networking/mailreaders/alot/notmuch.nix
new file mode 100644
index 000000000000..bd195b52d44e
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/alot/notmuch.nix
@@ -0,0 +1,27 @@
+{ lib
+
+, buildPythonPackage
+, notmuch
+, python
+, cffi
+}:
+
+buildPythonPackage {
+  pname = "notmuch2";
+  inherit (notmuch) version src;
+
+  sourceRoot = "notmuch-${notmuch.version}/bindings/python-cffi";
+
+  buildInputs = [ python notmuch cffi ];
+
+  # no tests
+  doCheck = false;
+  pythonImportsCheck = [ "notmuch2" ];
+
+  meta = with lib; {
+    description = "Pythonic bindings for the notmuch mail database using CFFI";
+    homepage = "https://notmuchmail.org/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ teto ];
+  };
+}
diff --git a/pkgs/development/python-modules/alot/default.nix b/pkgs/development/python-modules/alot/default.nix
deleted file mode 100644
index 6aa09f70ba3a..000000000000
--- a/pkgs/development/python-modules/alot/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{ lib, buildPythonPackage, python, fetchFromGitHub, isPy3k, pytestCheckHook
-, notmuch2, urwid, urwidtrees, twisted, python_magic, configobj, mock, file, gpgme
-, service-identity, gnupg, sphinx, gawk, procps, future , withManpage ? false
-}:
-
-buildPythonPackage rec {
-  pname = "alot";
-  version = "0.10";
-  outputs = [ "out" ] ++ lib.optional withManpage "man";
-
-  disabled = !isPy3k;
-
-  src = fetchFromGitHub {
-    owner = "pazz";
-    repo = "alot";
-    rev = version;
-    sha256 = "sha256-1reAq8X9VwaaZDY5UfvcFzHDKd71J88CqJgH3+ANjis=";
-  };
-
-  postPatch = ''
-    substituteInPlace alot/settings/manager.py --replace /usr/share "$out/share"
-  '';
-
-  nativeBuildInputs = lib.optional withManpage sphinx;
-
-  propagatedBuildInputs = [
-    notmuch2
-    urwid
-    urwidtrees
-    twisted
-    python_magic
-    configobj
-    service-identity
-    file
-    gpgme
-  ];
-
-  postBuild = lib.optionalString withManpage "make -C docs man";
-
-  checkInputs = [ gawk future mock gnupg procps pytestCheckHook ];
-  # some twisted tests need internet access
-  disabledTests = [
-    "test_env_set"
-    "test_no_spawn_no_stdin_attached"
-  ];
-
-  postInstall = let
-    completionPython = python.withPackages (ps: [ ps.configobj ]);
-  in lib.optionalString withManpage ''
-    mkdir -p $out/man
-    cp -r docs/build/man $out/man
-  ''
-  + ''
-    mkdir -p $out/share/{applications,alot}
-    cp -r extra/themes $out/share/alot
-
-    substituteInPlace extra/completion/alot-completion.zsh \
-      --replace "python3" "${completionPython.interpreter}"
-    install -D extra/completion/alot-completion.zsh $out/share/zsh/site-functions/_alot
-
-    sed "s,/usr/bin,$out/bin,g" extra/alot.desktop > $out/share/applications/alot.desktop
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/pazz/alot";
-    description = "Terminal MUA using notmuch mail";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ milibopp ];
-  };
-}
diff --git a/pkgs/development/python-modules/notmuch/2.nix b/pkgs/development/python-modules/notmuch/2.nix
deleted file mode 100644
index bd195b52d44e..000000000000
--- a/pkgs/development/python-modules/notmuch/2.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib
-
-, buildPythonPackage
-, notmuch
-, python
-, cffi
-}:
-
-buildPythonPackage {
-  pname = "notmuch2";
-  inherit (notmuch) version src;
-
-  sourceRoot = "notmuch-${notmuch.version}/bindings/python-cffi";
-
-  buildInputs = [ python notmuch cffi ];
-
-  # no tests
-  doCheck = false;
-  pythonImportsCheck = [ "notmuch2" ];
-
-  meta = with lib; {
-    description = "Pythonic bindings for the notmuch mail database using CFFI";
-    homepage = "https://notmuchmail.org/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ teto ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b953821145d8..4780c16e19f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24218,7 +24218,7 @@ with pkgs;
 
   alock = callPackage ../misc/screensavers/alock { };
 
-  inherit (python3Packages) alot;
+  alot = callPackage ../applications/networking/mailreaders/alot { };
 
   alpine = callPackage ../applications/networking/mailreaders/alpine {
     tcl = tcl-8_5;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 06aac66fd852..cbe6fba4cd34 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -458,8 +458,6 @@ in {
 
   allure-pytest = callPackage ../development/python-modules/allure-pytest { };
 
-  alot = callPackage ../development/python-modules/alot { };
-
   alpha-vantage = callPackage ../development/python-modules/alpha-vantage { };
 
   altair = callPackage ../development/python-modules/altair { };
@@ -5443,10 +5441,6 @@ in {
     inherit (pkgs) notmuch;
   };
 
-  notmuch2 = callPackage ../development/python-modules/notmuch/2.nix {
-    inherit (pkgs) notmuch;
-  };
-
   nototools = callPackage ../data/fonts/noto-fonts/tools.nix { };
 
   notus-scanner = callPackage ../development/python-modules/notus-scanner { };
