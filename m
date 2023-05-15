From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/46] plaso: init at 20230311
Date: Mon, 15 May 2023 13:31:36 +0000
Message-ID: <232046.patch.c81572cc3464@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/c81572cc34644b0373dfa033ce1d85e19d595b83
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plaso/default.nix          | 153 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 155 insertions(+)
 create mode 100644 pkgs/development/python-modules/plaso/default.nix

diff --git a/pkgs/development/python-modules/plaso/default.nix b/pkgs/development/python-modules/plaso/default.nix
new file mode 100644
index 000000000000..581cd6310fcc
--- /dev/null
+++ b/pkgs/development/python-modules/plaso/default.nix
@@ -0,0 +1,153 @@
+{ acstore
+, artifacts
+, bencode-py
+, buildPythonPackage
+, certifi
+, cffi
+, cryptography
+, defusedxml
+, dfdatetime
+, dfvfs
+, dfwinreg
+, fakeredis
+, fetchPypi
+, flor
+, future
+, lib
+, libbde-python
+, libcreg-python
+, libesedb-python
+, libevt-python
+, libevtx-python
+, libewf-python
+, libfsapfs-python
+, libfsext-python
+, libfsfat-python
+, libfshfs-python
+, libfsntfs-python
+, libfsxfs-python
+, libfvde-python
+, libfwnt-python
+, libfwsi-python
+, liblnk-python
+, libluksde-python
+, libmodi-python
+, libmsiecf-python
+, libolecf-python
+, libphdi-python
+, libqcow-python
+, libregf-python
+, libscca-python
+, libsigscan-python
+, libsmdev-python
+, libsmraw-python
+, libvhdi-python
+, libvmdk-python
+, libvsgpt-python
+, libvshadow-python
+, libvslvm-python
+, lz4
+, mock
+, opensearch-py
+, pefile
+, psutil
+, pyparsing
+, python-dateutil
+, pytsk3
+, pytz
+, pyxattr
+, pyyaml
+, pyzmq
+, redis
+, requests
+, six
+, xlsxwriter
+, yara-python
+}:
+
+buildPythonPackage rec {
+  pname = "plaso";
+
+  version = "20230311";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-hruwIXFfKiIBG/oEjOHGQbhzJVIRNmdVcGAHitxidWQ=";
+  };
+
+  propagatedBuildInputs = [
+    acstore
+    artifacts
+    bencode-py
+    certifi
+    cffi
+    cryptography
+    defusedxml
+    dfdatetime
+    dfvfs
+    dfwinreg
+    flor
+    future
+    libbde-python
+    libcreg-python
+    libesedb-python
+    libevt-python
+    libevtx-python
+    libewf-python
+    libfsapfs-python
+    libfsext-python
+    libfsfat-python
+    libfshfs-python
+    libfsntfs-python
+    libfsxfs-python
+    libfvde-python
+    libfwnt-python
+    libfwsi-python
+    liblnk-python
+    libluksde-python
+    libmodi-python
+    libmsiecf-python
+    libolecf-python
+    libphdi-python
+    libqcow-python
+    libregf-python
+    libscca-python
+    libsigscan-python
+    libsmdev-python
+    libsmraw-python
+    libvhdi-python
+    libvmdk-python
+    libvsgpt-python
+    libvshadow-python
+    libvslvm-python
+    lz4
+    opensearch-py
+    pefile
+    psutil
+    pyparsing
+    python-dateutil
+    pytsk3
+    pytz
+    pyxattr
+    pyyaml
+    pyzmq
+    redis
+    requests
+    six
+    xlsxwriter
+    yara-python
+  ];
+
+  nativeCheckInputs = [ mock fakeredis ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description =
+      "Plaso (Plaso Langar Að Safna Öllu), or super timeline all the things, is a Python-based engine used by several tools for automatic creation of timelines";
+    homepage = "https://github.com/log2timeline/plaso";
+    downloadPage = "https://github.com/log2timeline/plaso/releases";
+    maintainers = [ maintainers.jayrovacsek ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b31231059ea..141304c58f1d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7804,6 +7804,8 @@ self: super: with self; {
 
   plaid-python = callPackage ../development/python-modules/plaid-python { };
 
+  plaso = callPackage ../development/python-modules/plaso { };
+
   plantuml = callPackage ../development/python-modules/plantuml { };
 
   plantuml-markdown = callPackage ../development/python-modules/plantuml-markdown {
