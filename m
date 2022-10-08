From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3.pkgs.linien-{server,client,gui}: init at 0.5.3
Date: Sat, 08 Oct 2022 21:52:10 +0000
Message-ID: <195144.patch.e8df317b24b0@nixpkgs.nixlore.dev>
In-Reply-To: <195144@nixpkgs.nixlore.dev>
References: <195144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195144/commits/e8df317b24b0b871ef4677f13921c93060544bff
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../add-client-python-package-to-gui.patch    | 13 +++
 .../python-modules/linien/client.nix          | 11 +++
 .../python-modules/linien/common.nix          | 89 +++++++++++++++++++
 .../development/python-modules/linien/gui.nix | 28 ++++++
 .../python-modules/linien/server.nix          | 24 +++++
 pkgs/top-level/python-packages.nix            |  4 +
 6 files changed, 169 insertions(+)
 create mode 100644 pkgs/development/python-modules/linien/add-client-python-package-to-gui.patch
 create mode 100644 pkgs/development/python-modules/linien/client.nix
 create mode 100644 pkgs/development/python-modules/linien/common.nix
 create mode 100644 pkgs/development/python-modules/linien/gui.nix
 create mode 100644 pkgs/development/python-modules/linien/server.nix

diff --git a/pkgs/development/python-modules/linien/add-client-python-package-to-gui.patch b/pkgs/development/python-modules/linien/add-client-python-package-to-gui.patch
new file mode 100644
index 000000000000..94c8674cbb09
--- /dev/null
+++ b/pkgs/development/python-modules/linien/add-client-python-package-to-gui.patch
@@ -0,0 +1,13 @@
+diff --git i/setup_gui.py w/setup_gui.py
+index b47f0fb..2b95efb 100644
+--- i/setup_gui.py
++++ w/setup_gui.py
+@@ -38,7 +38,7 @@ setuptools.setup(
+     url="https://github.com/linien-org/linien",
+     # IMPORTANT: any changes have to be made in setup_client_and_gui.py
+     # of flathub repo as well
+-    packages=["linien", "linien.gui", "linien.gui.ui"],
++    packages=["linien", "linien.client", "linien.gui", "linien.gui.ui"],
+     classifiers=[
+         "Programming Language :: Python :: 3",
+         "License :: OSI Approved :: GNU General Public License v3 (GPLv3)",
diff --git a/pkgs/development/python-modules/linien/client.nix b/pkgs/development/python-modules/linien/client.nix
new file mode 100644
index 000000000000..a4f47df61146
--- /dev/null
+++ b/pkgs/development/python-modules/linien/client.nix
@@ -0,0 +1,11 @@
+{ callPackage
+, paramiko
+, cma
+}:
+
+callPackage ./common.nix {
+  propagatedBuildInputs = [
+    paramiko
+    cma
+  ];
+} "client"
diff --git a/pkgs/development/python-modules/linien/common.nix b/pkgs/development/python-modules/linien/common.nix
new file mode 100644
index 000000000000..94c2b884fdc2
--- /dev/null
+++ b/pkgs/development/python-modules/linien/common.nix
@@ -0,0 +1,89 @@
+{ lib
+, fetchFromGitHub
+, fetchpatch
+, buildPythonPackage
+, propagatedBuildInputs ? []
+, nativeBuildInputs ? []
+, preFixup ? ""
+, numpy
+, plumbum
+, rpyc
+, scipy
+, pytestCheckHook
+, pytest-plt
+, matplotlib
+, migen
+, misoc
+}:
+
+# subprj is either "GUI" / "Client" / "Server" - they are turned into lower
+# case in most usages
+subproject: let
+  subprj = lib.toLower subproject;
+  version = "0.5.3";
+# Not using rec to differentiate inputs from callPackage arguments to inputs
+# from buildPythonPackage arguments
+in buildPythonPackage {
+  pname = "linien-${subprj}";
+  inherit version;
+  # The pypi package named `linien` contains only the gui python package, and
+  # it doesn't contain the tests. Using this src, we get the tests and we can
+  # build all linien-* packages with the same src.
+  src = fetchFromGitHub {
+    owner = "linien-org";
+    repo = "linien";
+    rev = "v${version}";
+    hash = "sha256-VOT/mw4o9dbkrtMxL0Ar5UcnxsZ7CYcoTj+VVrWADR4=";
+  };
+  patches = [
+    # Removes unrequired uuid dependency, see:
+    # https://github.com/linien-org/linien/pull/289
+    (fetchpatch {
+      url = "https://github.com/doronbehar/linien/commit/58fd44aee33858b5550e239039a96e6df5a31b2a.patch";
+      hash = "sha256-hg6bNSLcYruD3f3owo4aKeuRfhABTPZej3gPOJKrQ54=";
+    })
+  ] ++ lib.optionals (subprj == "gui") [
+    # From some reason upstream didn't add the linien.client package which is
+    # needed when running the gui - it's also unavailable in the pypi package
+    # named `linien`. See https://github.com/linien-org/linien/issues/290
+    ./add-client-python-package-to-gui.patch
+  ];
+  postPatch = ''
+    # Fool the python builder
+    ln -s setup_${subprj}.py setup.py
+    # Add a missing VERSION file to fix build not from pypi
+    echo ${version} > linien/VERSION
+    # Remove dependencies pinning, doesn't remove pinning of linien-client
+    sed -i -E 's/([a-zA-Z0-9])[><=]{2}.*",/\1",/g' setup_${subprj}.py
+  '';
+
+  propagatedBuildInputs = propagatedBuildInputs ++ [
+    numpy
+    plumbum
+    rpyc
+    scipy
+  ];
+
+  # The tests are identical to all subprojects and they take a long time, so
+  # run them only for one of the subprojects.
+  doCheck = (subprj == "server");
+  checkInputs = [
+    pytestCheckHook
+    pytest-plt
+    matplotlib
+    migen
+    misoc
+  ];
+
+  inherit
+    nativeBuildInputs
+    preFixup
+  ;
+
+  meta = with lib; {
+    description = "Spectroscopy lock application using RedPitaya: ${subproject}";
+    homepage = "https://github.com/linien-org/linien";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/development/python-modules/linien/gui.nix b/pkgs/development/python-modules/linien/gui.nix
new file mode 100644
index 000000000000..60f856611345
--- /dev/null
+++ b/pkgs/development/python-modules/linien/gui.nix
@@ -0,0 +1,28 @@
+{ callPackage
+, click
+, paramiko
+, pyqtgraph
+, pyqt5
+, qt5
+, superqt
+, linien-client
+, appdirs
+}:
+
+callPackage ./common.nix {
+  propagatedBuildInputs = [
+    click
+    paramiko
+    pyqtgraph
+    pyqt5
+    superqt
+    linien-client
+    appdirs
+  ];
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+  ];
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+} "GUI"
diff --git a/pkgs/development/python-modules/linien/server.nix b/pkgs/development/python-modules/linien/server.nix
new file mode 100644
index 000000000000..dd203c13b483
--- /dev/null
+++ b/pkgs/development/python-modules/linien/server.nix
@@ -0,0 +1,24 @@
+{ callPackage
+, click
+, cma
+, myhdl
+, pylpsd
+, pyrp3
+}:
+
+callPackage ./common.nix {
+  # The server is usually installed by the GUI on a Redpitaya machine where
+  # there's no Nix available by default. The server also includes bash scripts
+  # to start and stop it, along with authentication environment variables
+  # passed from the client to the server when it connects via ssh to it.
+  # Ideally upstream would have changed the design of the server so it'd work
+  # with systemd and make the authentication work with a better technology then
+  # environment variables.
+  propagatedBuildInputs = [
+    click
+    cma
+    myhdl
+    pylpsd
+    pyrp3
+  ];
+} "server"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 813dbf55f4ff..173708aeb6c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5299,6 +5299,10 @@ self: super: with self; {
 
   lingua = callPackage ../development/python-modules/lingua { };
 
+  linien-server = callPackage ../development/python-modules/linien/server.nix { };
+  linien-client = callPackage ../development/python-modules/linien/client.nix { };
+  linien-gui = callPackage ../development/python-modules/linien/gui.nix { };
+
   linkify-it-py = callPackage ../development/python-modules/linkify-it-py { };
 
   linode-api = callPackage ../development/python-modules/linode-api { };
