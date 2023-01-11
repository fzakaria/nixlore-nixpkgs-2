From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eduvpn-client: init at 3.1.0
Date: Wed, 11 Jan 2023 10:29:58 +0000
Message-ID: <210180.patch.a0577faf056d@nixpkgs.nixlore.dev>
In-Reply-To: <210180@nixpkgs.nixlore.dev>
References: <210180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210180/commits/a0577faf056df770b513ace696531986612be5a1
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add eduvpn-client, a Linux client and Python client API for eduVPN.

https://github.com/eduvpn/python-eduvpn-client/releases/tag/3.1.0
---
 .../0001-remove-pytest-runner.patch           | 12 +++
 .../python-modules/eduvpn-client/default.nix  | 78 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 94 insertions(+)
 create mode 100644 pkgs/development/python-modules/eduvpn-client/0001-remove-pytest-runner.patch
 create mode 100644 pkgs/development/python-modules/eduvpn-client/default.nix

diff --git a/pkgs/development/python-modules/eduvpn-client/0001-remove-pytest-runner.patch b/pkgs/development/python-modules/eduvpn-client/0001-remove-pytest-runner.patch
new file mode 100644
index 000000000000..f7ba01c7f874
--- /dev/null
+++ b/pkgs/development/python-modules/eduvpn-client/0001-remove-pytest-runner.patch
@@ -0,0 +1,12 @@
+diff --git a/setup.py b/setup.py
+index f35017d..60bd4d5 100644
+--- a/setup.py
++++ b/setup.py
+@@ -73,7 +73,6 @@ setup(
+     long_description=long_description,
+     long_description_content_type="text/markdown",
+     license="GPL3",
+-    setup_requires=['pytest-runner'],
+     tests_require=tests_require,
+     test_suite="tests",
+     keywords="vpn openvpn networking security",
diff --git a/pkgs/development/python-modules/eduvpn-client/default.nix b/pkgs/development/python-modules/eduvpn-client/default.nix
new file mode 100644
index 000000000000..347a6c1263a9
--- /dev/null
+++ b/pkgs/development/python-modules/eduvpn-client/default.nix
@@ -0,0 +1,78 @@
+{ lib
+, buildPythonPackage
+, dbus-python
+, fetchFromGitHub
+, gdk-pixbuf
+, gobject-introspection
+, gtk3
+, libnotify
+, networkmanager
+, pygobject3
+, pytest-runner
+, pynacl
+, pytestCheckHook
+, requests_oauthlib
+, setuptools
+, wrapGAppsHook
+}:
+
+buildPythonPackage rec {
+  pname = "eduvpn-client";
+  version = "3.1.0";
+
+  src = fetchFromGitHub {
+    owner = "eduvpn";
+    repo = "python-${pname}";
+    rev = version;
+    hash = "sha256-dCVCXCPw0PCE0d6KPmuhv/V4WVQS+ucQbWoR0Lx5TDk=";
+  };
+
+  dontWrapGApps = true;
+
+  nativeBuildInputs = [
+    gdk-pixbuf
+    gobject-introspection
+    wrapGAppsHook
+  ];
+
+  patches = [
+    ./0001-remove-pytest-runner.patch
+  ];
+
+  buildInputs = [
+    gtk3
+    libnotify
+    networkmanager
+  ];
+
+  propagatedBuildInputs = [
+    dbus-python
+    pygobject3
+    pynacl
+    requests_oauthlib
+    setuptools
+  ];
+
+  postPatch = ''
+    substituteInPlace eduvpn/utils.py \
+      --replace "/usr/local" "$out"
+  '';
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}");
+  '';
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    changelog = "https://raw.githubusercontent.com/eduvpn/python-eduvpn-client/${version}/CHANGES.md";
+    description = "Linux client and Python client API for eduVPN";
+    homepage = "https://eduvpn.org";
+    license = licenses.gpl3;
+    mainProgram = "eduvpn-gui";
+    maintainers = with maintainers; [ kilianar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 763a6e0e62dd..7f28e9c66eb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1409,6 +1409,8 @@ with pkgs;
 
   copier = callPackage ../tools/misc/copier { };
 
+  eduvpn-client = with python3Packages; toPythonApplication eduvpn-client;
+
   gamemode = callPackage ../tools/games/gamemode {
     libgamemode32 = pkgsi686Linux.gamemode.lib;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be3ea429793e..c738122da05c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2943,6 +2943,8 @@ self: super: with self; {
     inherit (pkgs) edlib;
   };
 
+  eduvpn-client = callPackage ../development/python-modules/eduvpn-client { };
+
   edward = callPackage ../development/python-modules/edward { };
 
   effect = callPackage ../development/python-modules/effect { };
