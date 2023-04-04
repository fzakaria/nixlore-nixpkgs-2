From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plaso: init at 20230311
Date: Tue, 04 Apr 2023 03:30:45 +0000
Message-ID: <224579.patch.98b78dbb7179@nixpkgs.nixlore.dev>
In-Reply-To: <224579@nixpkgs.nixlore.dev>
References: <224579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224579/commits/98b78dbb71798549e28632b76f992ac94a996ee3
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes a range of dependencies as new python package additions to
support plaso deployment at most recent versions

Adds darwin fix for broken build related to pyxattr as a dependency of plaso
---
 maintainers/maintainer-list.nix               |   6 ++
 .../python-modules/acstore/default.nix        |  21 ++++
 .../python-modules/artifacts/default.nix      |  22 ++++
 .../python-modules/dfdatetime/default.nix     |  21 ++++
 .../python-modules/dfvfs/default.nix          |  61 +++++++++++
 .../python-modules/dfwinreg/default.nix       |  27 +++++
 .../python-modules/dtfabric/default.nix       |  25 +++++
 .../python-modules/flor/default.nix           |  20 ++++
 .../python-modules/libbde-python/default.nix  |  21 ++++
 .../python-modules/libcreg-python/default.nix |  20 ++++
 .../libesedb-python/default.nix               |  20 ++++
 .../python-modules/libevt-python/default.nix  |  20 ++++
 .../python-modules/libevtx-python/default.nix |  20 ++++
 .../python-modules/libewf-python/default.nix  |  22 ++++
 .../libfsapfs-python/default.nix              |  22 ++++
 .../libfsext-python/default.nix               |  20 ++++
 .../libfsfat-python/default.nix               |  20 ++++
 .../libfshfs-python/default.nix               |  22 ++++
 .../libfsntfs-python/default.nix              |  20 ++++
 .../libfsxfs-python/default.nix               |  20 ++++
 .../python-modules/libfvde-python/default.nix |  22 ++++
 .../python-modules/libfwnt-python/default.nix |  20 ++++
 .../python-modules/libfwsi-python/default.nix |  20 ++++
 .../python-modules/liblnk-python/default.nix  |  20 ++++
 .../libluksde-python/default.nix              |  20 ++++
 .../python-modules/libmodi-python/default.nix |  22 ++++
 .../libmsiecf-python/default.nix              |  20 ++++
 .../libolecf-python/default.nix               |  20 ++++
 .../python-modules/libphdi-python/default.nix |  20 ++++
 .../python-modules/libqcow-python/default.nix |  22 ++++
 .../python-modules/libregf-python/default.nix |  20 ++++
 .../python-modules/libscca-python/default.nix |  20 ++++
 .../libsigscan-python/default.nix             |  20 ++++
 .../libsmdev-python/default.nix               |  20 ++++
 .../libsmraw-python/default.nix               |  20 ++++
 .../python-modules/libvhdi-python/default.nix |  20 ++++
 .../python-modules/libvmdk-python/default.nix |  22 ++++
 .../libvsgpt-python/default.nix               |  20 ++++
 .../libvshadow-python/default.nix             |  20 ++++
 .../libvslvm-python/default.nix               |  20 ++++
 .../python-modules/plaso/default.nix          | 101 ++++++++++++++++++
 .../python-modules/pytsk3/default.nix         |  23 ++++
 .../python-modules/pyxattr/default.nix        |  35 +++---
 pkgs/top-level/python-packages.nix            |  81 ++++++++++++++
 44 files changed, 1080 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/python-modules/acstore/default.nix
 create mode 100644 pkgs/development/python-modules/artifacts/default.nix
 create mode 100644 pkgs/development/python-modules/dfdatetime/default.nix
 create mode 100644 pkgs/development/python-modules/dfvfs/default.nix
 create mode 100644 pkgs/development/python-modules/dfwinreg/default.nix
 create mode 100644 pkgs/development/python-modules/dtfabric/default.nix
 create mode 100644 pkgs/development/python-modules/flor/default.nix
 create mode 100644 pkgs/development/python-modules/libbde-python/default.nix
 create mode 100644 pkgs/development/python-modules/libcreg-python/default.nix
 create mode 100644 pkgs/development/python-modules/libesedb-python/default.nix
 create mode 100644 pkgs/development/python-modules/libevt-python/default.nix
 create mode 100644 pkgs/development/python-modules/libevtx-python/default.nix
 create mode 100644 pkgs/development/python-modules/libewf-python/default.nix
 create mode 100644 pkgs/development/python-modules/libfsapfs-python/default.nix
 create mode 100644 pkgs/development/python-modules/libfsext-python/default.nix
 create mode 100644 pkgs/development/python-modules/libfsfat-python/default.nix
 create mode 100644 pkgs/development/python-modules/libfshfs-python/default.nix
 create mode 100644 pkgs/development/python-modules/libfsntfs-python/default.nix
 create mode 100644 pkgs/development/python-modules/libfsxfs-python/default.nix
 create mode 100644 pkgs/development/python-modules/libfvde-python/default.nix
 create mode 100644 pkgs/development/python-modules/libfwnt-python/default.nix
 create mode 100644 pkgs/development/python-modules/libfwsi-python/default.nix
 create mode 100644 pkgs/development/python-modules/liblnk-python/default.nix
 create mode 100644 pkgs/development/python-modules/libluksde-python/default.nix
 create mode 100644 pkgs/development/python-modules/libmodi-python/default.nix
 create mode 100644 pkgs/development/python-modules/libmsiecf-python/default.nix
 create mode 100644 pkgs/development/python-modules/libolecf-python/default.nix
 create mode 100644 pkgs/development/python-modules/libphdi-python/default.nix
 create mode 100644 pkgs/development/python-modules/libqcow-python/default.nix
 create mode 100644 pkgs/development/python-modules/libregf-python/default.nix
 create mode 100644 pkgs/development/python-modules/libscca-python/default.nix
 create mode 100644 pkgs/development/python-modules/libsigscan-python/default.nix
 create mode 100644 pkgs/development/python-modules/libsmdev-python/default.nix
 create mode 100644 pkgs/development/python-modules/libsmraw-python/default.nix
 create mode 100644 pkgs/development/python-modules/libvhdi-python/default.nix
 create mode 100644 pkgs/development/python-modules/libvmdk-python/default.nix
 create mode 100644 pkgs/development/python-modules/libvsgpt-python/default.nix
 create mode 100644 pkgs/development/python-modules/libvshadow-python/default.nix
 create mode 100644 pkgs/development/python-modules/libvslvm-python/default.nix
 create mode 100644 pkgs/development/python-modules/plaso/default.nix
 create mode 100644 pkgs/development/python-modules/pytsk3/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b9ccd3c4284f..e6fe7547003e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6818,6 +6818,12 @@
     githubId = 5579359;
     name = "Jason Yundt";
   };
+  jayrovacsek = {
+    email = "nixpkgs@jay.rovacsek.com";
+    name = "Jay Rovacsek";
+    github = "JayRovacsek";
+    githubId = 29395089;
+  };
   jb55 = {
     email = "jb55@jb55.com";
     github = "jb55";
diff --git a/pkgs/development/python-modules/acstore/default.nix b/pkgs/development/python-modules/acstore/default.nix
new file mode 100644
index 000000000000..95ab547ba60e
--- /dev/null
+++ b/pkgs/development/python-modules/acstore/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "acstore";
+  name = pname;
+  version = "20230226";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-MDeWOU1cv6dW8LL2UmdUbSwm0vg4YfxvpTDTb15+/+s=";
+  };
+
+  meta = with lib; {
+    description =
+      "ACStore, or Attribute Container Storage, provides a stand-alone implementation to read and write attribute container storage files";
+    platforms = platforms.all;
+    homepage = "https://github.com/log2timeline/acstore";
+    downloadPage = "https://github.com/log2timeline/acstore/releases";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jayrovacsek ];
+  };
+}
diff --git a/pkgs/development/python-modules/artifacts/default.nix b/pkgs/development/python-modules/artifacts/default.nix
new file mode 100644
index 000000000000..b4ab0d20a90d
--- /dev/null
+++ b/pkgs/development/python-modules/artifacts/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchPypi, lib, pyyaml }:
+buildPythonPackage rec {
+  pname = "artifacts";
+  name = pname;
+  version = "20221219";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-rCmmzA9OmUiJPVrOJu2N61zj6Z4MysJP6fOTKRibCm0=";
+  };
+
+  meta = with lib; {
+    description =
+      "A free, community-sourced, machine-readable knowledge base of forensic artifacts that the world can use both as an information source and within other tools";
+    homepage = "https://github.com/ForensicArtifacts/artifacts";
+    downloadPage = "https://github.com/ForensicArtifacts/artifacts/releases";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jayrovacsek ];
+  };
+
+  propagatedBuildInputs = [ pyyaml ];
+}
diff --git a/pkgs/development/python-modules/dfdatetime/default.nix b/pkgs/development/python-modules/dfdatetime/default.nix
new file mode 100644
index 000000000000..aea108e5c6b4
--- /dev/null
+++ b/pkgs/development/python-modules/dfdatetime/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib, pyyaml }:
+buildPythonPackage rec {
+  pname = "dfdatetime";
+  name = pname;
+  version = "20230225";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-k7Wbxeyca1r9jrNzK+q5K/EGQhG/Zgbqy/VAEYoWB+U=";
+  };
+
+  meta = with lib; {
+    description =
+      "dfDateTime, or Digital Forensics date and time, provides date and time objects to preserve accuracy and precision";
+    platforms = platforms.all;
+    homepage = "https://github.com/log2timeline/dfdatetime";
+    downloadPage = "https://github.com/log2timeline/dfdatetime/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/dfvfs/default.nix b/pkgs/development/python-modules/dfvfs/default.nix
new file mode 100644
index 000000000000..524d69fa01e7
--- /dev/null
+++ b/pkgs/development/python-modules/dfvfs/default.nix
@@ -0,0 +1,61 @@
+{ buildPythonPackage, fetchPypi, lib, cffi, cryptography, dfdatetime, dtfabric
+, libbde-python, libewf-python, libfsapfs-python, libfsext-python
+, libfsfat-python, libfshfs-python, libfsntfs-python, libfsxfs-python
+, libfvde-python, libfwnt-python, libluksde-python, libmodi-python
+, libphdi-python, libqcow-python, libsigscan-python, libsmdev-python
+, libsmraw-python, libvhdi-python, libvmdk-python, libvsgpt-python
+, libvshadow-python, libvslvm-python, pytsk3, pyxattr, pyyaml }:
+buildPythonPackage rec {
+  pname = "dfvfs";
+  name = pname;
+  version = "20221224";
+
+  meta = with lib; {
+    description =
+      "dfVFS, or Digital Forensics Virtual File System, provides read-only access to file-system objects from various storage media types and file formats";
+    platforms = platforms.all;
+    homepage = "https://github.com/log2timeline/dfvfs";
+    downloadPage = "https://github.com/log2timeline/dfvfs/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.asl20;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-IxkoXVDUztPKf+m3UxLLxneUuPgTBvkikTyButPIKeA=";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    cffi
+    cryptography
+    dfdatetime
+    dtfabric
+    libbde-python
+    libewf-python
+    libfsapfs-python
+    libfsext-python
+    libfsfat-python
+    libfshfs-python
+    libfsntfs-python
+    libfsxfs-python
+    libfvde-python
+    libfwnt-python
+    libluksde-python
+    libmodi-python
+    libphdi-python
+    libqcow-python
+    libsigscan-python
+    libsmdev-python
+    libsmraw-python
+    libvhdi-python
+    libvmdk-python
+    libvsgpt-python
+    libvshadow-python
+    libvslvm-python
+    pytsk3
+    pyxattr
+    pyyaml
+  ];
+}
diff --git a/pkgs/development/python-modules/dfwinreg/default.nix b/pkgs/development/python-modules/dfwinreg/default.nix
new file mode 100644
index 000000000000..4c9157749af3
--- /dev/null
+++ b/pkgs/development/python-modules/dfwinreg/default.nix
@@ -0,0 +1,27 @@
+{ buildPythonPackage, fetchPypi, lib, dfdatetime, libregf-python, libcreg-python
+, dtfabric, pyyaml }:
+buildPythonPackage rec {
+  pname = "dfwinreg";
+  name = pname;
+  version = "20221218";
+
+  meta = with lib; {
+    description =
+      "dfWinReg, or Digital Forensics Windows Registry, provides read-only access to Windows Registry objects";
+    platforms = platforms.all;
+    homepage = "https://github.com/log2timeline/dfwinreg";
+    downloadPage = "https://github.com/log2timeline/dfwinreg/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.asl20;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-qY49wRXGuK86lE12pJz17AxbKg+oAD2sXXy8eLS3LS0=";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs =
+    [ dfdatetime libregf-python libcreg-python pyyaml dtfabric ];
+}
diff --git a/pkgs/development/python-modules/dtfabric/default.nix b/pkgs/development/python-modules/dtfabric/default.nix
new file mode 100644
index 000000000000..285d5bcc338c
--- /dev/null
+++ b/pkgs/development/python-modules/dtfabric/default.nix
@@ -0,0 +1,25 @@
+{ buildPythonPackage, fetchPypi, lib, pyyaml, mock }:
+buildPythonPackage rec {
+  pname = "dtfabric";
+  name = pname;
+  version = "20221218";
+
+  meta = with lib; {
+    description =
+      "dtFabric, or data type fabric, is a project to manage data types and structures, as used in the libyal projects";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/dtfabric/";
+    downloadPage = "https://github.com/libyal/dtfabric/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.asl20;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-E4HOdIBj0Mcy/PNDStwXmsjwW3WpZJYmFDDWvRaTPlU=";
+  };
+
+  nativeCheckInputs = [ mock ];
+
+  propagatedBuildInputs = [ pyyaml ];
+}
diff --git a/pkgs/development/python-modules/flor/default.nix b/pkgs/development/python-modules/flor/default.nix
new file mode 100644
index 000000000000..317603b6691e
--- /dev/null
+++ b/pkgs/development/python-modules/flor/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "Flor";
+  name = pname;
+  version = "1.1.3";
+
+  meta = with lib; {
+    description = "An efficient Bloom filter implementation in Python";
+    platforms = platforms.all;
+    homepage = "https://github.com/DCSO/flor";
+    downloadPage = "https://github.com/DCSO/flor/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.bsd3;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-H6wQHhYURtuy7lN51blQuwFf5tkFaDhaVJtTjKEv6UI=";
+  };
+}
diff --git a/pkgs/development/python-modules/libbde-python/default.nix b/pkgs/development/python-modules/libbde-python/default.nix
new file mode 100644
index 000000000000..70a02f399e69
--- /dev/null
+++ b/pkgs/development/python-modules/libbde-python/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libbde-python";
+  name = pname;
+  version = "20221031";
+
+  meta = with lib; {
+    description =
+      "libbde is a library to access the BitLocker Drive Encryption (BDE) format";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libbde/";
+    downloadPage = "https://github.com/libyal/libbde/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-62n9EgbdokMmmh3KQnFJdVZLVaRYc2ARyTwRJ10jOzA=";
+  };
+}
diff --git a/pkgs/development/python-modules/libcreg-python/default.nix b/pkgs/development/python-modules/libcreg-python/default.nix
new file mode 100644
index 000000000000..0ced5cb3c94d
--- /dev/null
+++ b/pkgs/development/python-modules/libcreg-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libcreg-python";
+  name = pname;
+  version = "20221022";
+
+  meta = with lib; {
+    description = "Python bindings module for libcreg";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libcreg/";
+    downloadPage = "https://github.com/libyal/libcreg/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-N/E0u3WyXe+zRT0NAr0OoeqlNiQQcZsI6hTgD+JhsAo=";
+  };
+}
diff --git a/pkgs/development/python-modules/libesedb-python/default.nix b/pkgs/development/python-modules/libesedb-python/default.nix
new file mode 100644
index 000000000000..8b3252c17063
--- /dev/null
+++ b/pkgs/development/python-modules/libesedb-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libesedb-python";
+  name = pname;
+  version = "20220806";
+
+  meta = with lib; {
+    description = "Python bindings module for libesedb";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libesedb/";
+    downloadPage = "https://github.com/libyal/libesedb/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-MJ6xvtuhxuf4sKGQ7aHolu8UlEcmN7dzbStFBSrVU+g=";
+  };
+}
diff --git a/pkgs/development/python-modules/libevt-python/default.nix b/pkgs/development/python-modules/libevt-python/default.nix
new file mode 100644
index 000000000000..69bf837a11d9
--- /dev/null
+++ b/pkgs/development/python-modules/libevt-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libevt-python";
+  name = pname;
+  version = "20221022";
+
+  meta = with lib; {
+    description = "Python bindings module for libevt";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libevt/";
+    downloadPage = "https://github.com/libyal/libevt/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-mzPp2iFc8e60V4oEacai9V0H/xnNzoqMgGTtA9Rkvyc=";
+  };
+}
diff --git a/pkgs/development/python-modules/libevtx-python/default.nix b/pkgs/development/python-modules/libevtx-python/default.nix
new file mode 100644
index 000000000000..1baead2f1da3
--- /dev/null
+++ b/pkgs/development/python-modules/libevtx-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libevtx-python";
+  name = pname;
+  version = "20221101";
+
+  meta = with lib; {
+    description = "Python bindings module for libevtx";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libevtx/";
+    downloadPage = "https://github.com/libyal/libevtx/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-2ABOow7Dq9W2MS4J221OQ6OX1UqQZ9reseZpu7/qDTc=";
+  };
+}
diff --git a/pkgs/development/python-modules/libewf-python/default.nix b/pkgs/development/python-modules/libewf-python/default.nix
new file mode 100644
index 000000000000..dc5088671806
--- /dev/null
+++ b/pkgs/development/python-modules/libewf-python/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+buildPythonPackage rec {
+  pname = "libewf-python";
+  name = pname;
+  version = "20230212";
+
+  meta = with lib; {
+    description = "Python bindings module for libewf";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libewf/";
+    downloadPage = "https://github.com/libyal/libewf/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  buildInputs = [ zlib ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-a7bPJVovPukGWrOV1peM314w9alB3Kk+Ow1WMlD5+LA=";
+  };
+}
diff --git a/pkgs/development/python-modules/libfsapfs-python/default.nix b/pkgs/development/python-modules/libfsapfs-python/default.nix
new file mode 100644
index 000000000000..c9f5eb2aff19
--- /dev/null
+++ b/pkgs/development/python-modules/libfsapfs-python/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+buildPythonPackage rec {
+  pname = "libfsapfs-python";
+  name = pname;
+  version = "20221102";
+
+  meta = with lib; {
+    description = "Python bindings module for libfsapfs";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libfsapfs/";
+    downloadPage = "https://github.com/libyal/libfsapfs/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  buildInputs = [ zlib ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-v6lD23VJXONC59QC2kkZ2KdThUSXuv7qBdgFXWPu3Wc=";
+  };
+}
diff --git a/pkgs/development/python-modules/libfsext-python/default.nix b/pkgs/development/python-modules/libfsext-python/default.nix
new file mode 100644
index 000000000000..8c9907f6b1ad
--- /dev/null
+++ b/pkgs/development/python-modules/libfsext-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libfsext-python";
+  name = pname;
+  version = "20220829";
+
+  meta = with lib; {
+    description = "Python bindings module for libfsext";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libfsext/";
+    downloadPage = "https://github.com/libyal/libfsext/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-uldQDxEpImrl5oDw3Sy9Axj+oveqx6jhrS4HMeI/R5M=";
+  };
+}
diff --git a/pkgs/development/python-modules/libfsfat-python/default.nix b/pkgs/development/python-modules/libfsfat-python/default.nix
new file mode 100644
index 000000000000..1102935ba785
--- /dev/null
+++ b/pkgs/development/python-modules/libfsfat-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libfsfat-python";
+  name = pname;
+  version = "20220925";
+
+  meta = with lib; {
+    description = "Python bindings module for libfsfat";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libfsfat/";
+    downloadPage = "https://github.com/libyal/libfsfat/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-dv1pGbNO73xogXrmon1swmjNu5ICEIKKx/D3uWdNNp4=";
+  };
+}
diff --git a/pkgs/development/python-modules/libfshfs-python/default.nix b/pkgs/development/python-modules/libfshfs-python/default.nix
new file mode 100644
index 000000000000..6f0b961fbd8e
--- /dev/null
+++ b/pkgs/development/python-modules/libfshfs-python/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+buildPythonPackage rec {
+  pname = "libfshfs-python";
+  name = pname;
+  version = "20220831";
+
+  meta = with lib; {
+    description = "Python bindings module for libfshfs";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libfshfs/";
+    downloadPage = "https://github.com/libyal/libfshfs/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  buildInputs = [ zlib ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-vKZapQz/xK/YrvZ4+rMCdId8j/6EjiBnM4AMwD1E108=";
+  };
+}
diff --git a/pkgs/development/python-modules/libfsntfs-python/default.nix b/pkgs/development/python-modules/libfsntfs-python/default.nix
new file mode 100644
index 000000000000..c2053b4ceb1c
--- /dev/null
+++ b/pkgs/development/python-modules/libfsntfs-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libfsntfs-python";
+  name = pname;
+  version = "20221023";
+
+  meta = with lib; {
+    description = "Python bindings module for libfsntfs";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libfsntfs/";
+    downloadPage = "https://github.com/libyal/libfsntfs/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-tjdkHy/ttKVlGucC9/0bk9ni2J5LdvD07e/mOLX25Zg=";
+  };
+}
diff --git a/pkgs/development/python-modules/libfsxfs-python/default.nix b/pkgs/development/python-modules/libfsxfs-python/default.nix
new file mode 100644
index 000000000000..c12de976cd14
--- /dev/null
+++ b/pkgs/development/python-modules/libfsxfs-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libfsxfs-python";
+  name = pname;
+  version = "20220829";
+
+  meta = with lib; {
+    description = "Python bindings module for libfsxfs";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libfsxfs/";
+    downloadPage = "https://github.com/libyal/libfsxfs/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-mNvSLO/B69zQILEcVTTbL3YXJJJOm0o74SG2HZ0+U0M=";
+  };
+}
diff --git a/pkgs/development/python-modules/libfvde-python/default.nix b/pkgs/development/python-modules/libfvde-python/default.nix
new file mode 100644
index 000000000000..3b487eb2a8d2
--- /dev/null
+++ b/pkgs/development/python-modules/libfvde-python/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+buildPythonPackage rec {
+  pname = "libfvde-python";
+  name = pname;
+  version = "20220915";
+
+  meta = with lib; {
+    description = "Python bindings module for libfvde";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libfvde/";
+    downloadPage = "https://github.com/libyal/libfvde/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  buildInputs = [ zlib ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-tEmmSvcse7/oxObigJHcTl00WTDh5oQjX9qSbkomAzM=";
+  };
+}
diff --git a/pkgs/development/python-modules/libfwnt-python/default.nix b/pkgs/development/python-modules/libfwnt-python/default.nix
new file mode 100644
index 000000000000..15893f1e3c6d
--- /dev/null
+++ b/pkgs/development/python-modules/libfwnt-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libfwnt-python";
+  name = pname;
+  version = "20220922";
+
+  meta = with lib; {
+    description = "Python bindings module for libfwnt";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libfwnt/";
+    downloadPage = "https://github.com/libyal/libfwnt/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-SCUK5cNpMNdUAj1PSXhqhgnAV8VWfDf4vYHiasmmXaE=";
+  };
+}
diff --git a/pkgs/development/python-modules/libfwsi-python/default.nix b/pkgs/development/python-modules/libfwsi-python/default.nix
new file mode 100644
index 000000000000..4eaf624c4968
--- /dev/null
+++ b/pkgs/development/python-modules/libfwsi-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libfwsi-python";
+  name = pname;
+  version = "20230114";
+
+  meta = with lib; {
+    description = "Python bindings module for libfwsi";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libfwsi/";
+    downloadPage = "https://github.com/libyal/libfwsi/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-ReYmz0jfoTfkWwjqSaPhzp5x7RE5jTlInGLi324wCQc=";
+  };
+}
diff --git a/pkgs/development/python-modules/liblnk-python/default.nix b/pkgs/development/python-modules/liblnk-python/default.nix
new file mode 100644
index 000000000000..1a1fdf57d0b6
--- /dev/null
+++ b/pkgs/development/python-modules/liblnk-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "liblnk-python";
+  name = pname;
+  version = "20230205";
+
+  meta = with lib; {
+    description = "Python bindings module for liblnk";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/liblnk/";
+    downloadPage = "https://github.com/libyal/liblnk/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-kgLwfYe7MPj5AYmCJMYna+wFMo3V8A62eNVQnVU8J0k=";
+  };
+}
diff --git a/pkgs/development/python-modules/libluksde-python/default.nix b/pkgs/development/python-modules/libluksde-python/default.nix
new file mode 100644
index 000000000000..3314c4aed704
--- /dev/null
+++ b/pkgs/development/python-modules/libluksde-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libluksde-python";
+  name = pname;
+  version = "20221103";
+
+  meta = with lib; {
+    description = "Python bindings module for libluksde";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libluksde/";
+    downloadPage = "https://github.com/libyal/libluksde/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-gPpmClunyK3QE889K30TK/gX2uGbVHQ3sjSWq67B5fY=";
+  };
+}
diff --git a/pkgs/development/python-modules/libmodi-python/default.nix b/pkgs/development/python-modules/libmodi-python/default.nix
new file mode 100644
index 000000000000..ed28a8603394
--- /dev/null
+++ b/pkgs/development/python-modules/libmodi-python/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+buildPythonPackage rec {
+  pname = "libmodi-python";
+  name = pname;
+  version = "20221023";
+
+  meta = with lib; {
+    description = "Python bindings module for libmodi";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libmodi/";
+    downloadPage = "https://github.com/libyal/libmodi/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  buildInputs = [ zlib ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Rlqj+f8NijKi30X/r3/6wcyYl301CH91njC86vF+3co=";
+  };
+}
diff --git a/pkgs/development/python-modules/libmsiecf-python/default.nix b/pkgs/development/python-modules/libmsiecf-python/default.nix
new file mode 100644
index 000000000000..5fb36d2276f6
--- /dev/null
+++ b/pkgs/development/python-modules/libmsiecf-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libmsiecf-python";
+  name = pname;
+  version = "20221024";
+
+  meta = with lib; {
+    description = "Python bindings module for libmsiecf";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libmsiecf/";
+    downloadPage = "https://github.com/libyal/libmsiecf/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-8Ch7mVkgUFEFWquOq/oamOTFd63/vQ1QOuxTdVSoiLg=";
+  };
+}
diff --git a/pkgs/development/python-modules/libolecf-python/default.nix b/pkgs/development/python-modules/libolecf-python/default.nix
new file mode 100644
index 000000000000..75c7dff66bd3
--- /dev/null
+++ b/pkgs/development/python-modules/libolecf-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libolecf-python";
+  name = pname;
+  version = "20221024";
+
+  meta = with lib; {
+    description = "Python bindings module for libolecf";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libolecf/";
+    downloadPage = "https://github.com/libyal/libolecf/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Wtj5f5NRxzc4x49Gh6gqIJ4UZvcEPuGp6NiAqry23qQ=";
+  };
+}
diff --git a/pkgs/development/python-modules/libphdi-python/default.nix b/pkgs/development/python-modules/libphdi-python/default.nix
new file mode 100644
index 000000000000..5f7dd8f5a009
--- /dev/null
+++ b/pkgs/development/python-modules/libphdi-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libphdi-python";
+  name = pname;
+  version = "20221025";
+
+  meta = with lib; {
+    description = "Python bindings module for libphdi";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libphdi/";
+    downloadPage = "https://github.com/libyal/libphdi/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-5FiLLvGv4470DdcKbWLEWpxAfn3aHwBmZuU98mAviGo=";
+  };
+}
diff --git a/pkgs/development/python-modules/libqcow-python/default.nix b/pkgs/development/python-modules/libqcow-python/default.nix
new file mode 100644
index 000000000000..686b9731e65b
--- /dev/null
+++ b/pkgs/development/python-modules/libqcow-python/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+buildPythonPackage rec {
+  pname = "libqcow-python";
+  name = pname;
+  version = "20221124";
+
+  meta = with lib; {
+    description = "Python bindings module for libqcow";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libqcow/";
+    downloadPage = "https://github.com/libyal/libqcow/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  buildInputs = [ zlib ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-p0CdNcT3t2KdiTp1g00gw9tsxmuoKXInfyQBhg+64nI=";
+  };
+}
diff --git a/pkgs/development/python-modules/libregf-python/default.nix b/pkgs/development/python-modules/libregf-python/default.nix
new file mode 100644
index 000000000000..995150c68a35
--- /dev/null
+++ b/pkgs/development/python-modules/libregf-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libregf-python";
+  name = pname;
+  version = "20221026";
+
+  meta = with lib; {
+    description = "Python bindings module for libregf";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libregf/";
+    downloadPage = "https://github.com/libyal/libregf/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-ofTpfiIERGE6YdM3mut/dl0P72tjiwp5tKBB0MaPZ6Q=";
+  };
+}
diff --git a/pkgs/development/python-modules/libscca-python/default.nix b/pkgs/development/python-modules/libscca-python/default.nix
new file mode 100644
index 000000000000..0693bf4ec698
--- /dev/null
+++ b/pkgs/development/python-modules/libscca-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libscca-python";
+  name = pname;
+  version = "20221027";
+
+  meta = with lib; {
+    description = "Python bindings module for libscca";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libscca/";
+    downloadPage = "https://github.com/libyal/libscca/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-vRM70TjuAKJ9Eehi/jtsnJaIVdMh+kA/VRDgcelXgrI=";
+  };
+}
diff --git a/pkgs/development/python-modules/libsigscan-python/default.nix b/pkgs/development/python-modules/libsigscan-python/default.nix
new file mode 100644
index 000000000000..d541cfcbcadb
--- /dev/null
+++ b/pkgs/development/python-modules/libsigscan-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libsigscan-python";
+  name = pname;
+  version = "20230109";
+
+  meta = with lib; {
+    description = "Python bindings module for libsigscan";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libsigscan/";
+    downloadPage = "https://github.com/libyal/libsigscan/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-T6Da1vG5gl+LGQmfuAP7wjnMpBCNo5hkA8bzmGvx/2M=";
+  };
+}
diff --git a/pkgs/development/python-modules/libsmdev-python/default.nix b/pkgs/development/python-modules/libsmdev-python/default.nix
new file mode 100644
index 000000000000..0ae182dd65c4
--- /dev/null
+++ b/pkgs/development/python-modules/libsmdev-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libsmdev-python";
+  name = pname;
+  version = "20221028";
+
+  meta = with lib; {
+    description = "Python bindings module for libsmdev";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libsmdev/";
+    downloadPage = "https://github.com/libyal/libsmdev/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-7UYGsw/udeXdQozYSiqPUPEyGQhYPoC3yQlrmmYJUb0=";
+  };
+}
diff --git a/pkgs/development/python-modules/libsmraw-python/default.nix b/pkgs/development/python-modules/libsmraw-python/default.nix
new file mode 100644
index 000000000000..301d61410b0b
--- /dev/null
+++ b/pkgs/development/python-modules/libsmraw-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libsmraw-python";
+  name = pname;
+  version = "20221028";
+
+  meta = with lib; {
+    description = "Python bindings module for libsmraw";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libsmraw/";
+    downloadPage = "https://github.com/libyal/libsmraw/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-g9Rfwie7+Q1aUmWnhc0ysscfh3ZCXpV0g0Gv1AM4cek=";
+  };
+}
diff --git a/pkgs/development/python-modules/libvhdi-python/default.nix b/pkgs/development/python-modules/libvhdi-python/default.nix
new file mode 100644
index 000000000000..9f8d77396a3a
--- /dev/null
+++ b/pkgs/development/python-modules/libvhdi-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libvhdi-python";
+  name = pname;
+  version = "20221124";
+
+  meta = with lib; {
+    description = "Python bindings module for libvhdi";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libvhdi/";
+    downloadPage = "https://github.com/libyal/libvhdi/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-IxDeXPBD8axii/2NF5ugG88GbzE64G56W1BLKgjdWQM=";
+  };
+}
diff --git a/pkgs/development/python-modules/libvmdk-python/default.nix b/pkgs/development/python-modules/libvmdk-python/default.nix
new file mode 100644
index 000000000000..f9bb03d206bd
--- /dev/null
+++ b/pkgs/development/python-modules/libvmdk-python/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+buildPythonPackage rec {
+  pname = "libvmdk-python";
+  name = pname;
+  version = "20221124";
+
+  meta = with lib; {
+    description = "Python bindings module for libvmdk";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libvmdk/";
+    downloadPage = "https://github.com/libyal/libvmdk/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  buildInputs = [ zlib ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-gUgogP/ccPfO5auRKEd5Q5B0GrRIleLt+By3LXiOYXo=";
+  };
+}
diff --git a/pkgs/development/python-modules/libvsgpt-python/default.nix b/pkgs/development/python-modules/libvsgpt-python/default.nix
new file mode 100644
index 000000000000..913bbb40cc89
--- /dev/null
+++ b/pkgs/development/python-modules/libvsgpt-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libvsgpt-python";
+  name = pname;
+  version = "20221029";
+
+  meta = with lib; {
+    description = "Python bindings module for libvsgpt";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libvsgpt/";
+    downloadPage = "https://github.com/libyal/libvsgpt/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-2GipPvRMA0viWQKIBCnp+PiLLpo4F0OeuNm0zMQ/SSU=";
+  };
+}
diff --git a/pkgs/development/python-modules/libvshadow-python/default.nix b/pkgs/development/python-modules/libvshadow-python/default.nix
new file mode 100644
index 000000000000..75fdad611090
--- /dev/null
+++ b/pkgs/development/python-modules/libvshadow-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+buildPythonPackage rec {
+  pname = "libvshadow-python";
+  name = pname;
+  version = "20221030";
+
+  meta = with lib; {
+    description = "Python bindings module for libvshadow";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libvshadow/";
+    downloadPage = "https://github.com/libyal/libvshadow/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-U9cwm8Nye9eDb77FkB39U3fBMqn1jCEqpbizcXZCLQg=";
+  };
+}
diff --git a/pkgs/development/python-modules/libvslvm-python/default.nix b/pkgs/development/python-modules/libvslvm-python/default.nix
new file mode 100644
index 000000000000..1b999238b863
--- /dev/null
+++ b/pkgs/development/python-modules/libvslvm-python/default.nix
@@ -0,0 +1,20 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "libvslvm-python";
+  name = pname;
+  version = "20221025";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-IUqSzlsTqZcqYBBXjY4MyRnOL6/Ks4FgBVN3fi70uA8=";
+  };
+
+  meta = with lib; {
+    description = "Python bindings module for libvslvm";
+    platforms = platforms.all;
+    homepage = "https://github.com/libyal/libvslvm/";
+    downloadPage = "https://github.com/libyal/libvslvm/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.lgpl3Plus;
+  };
+}
diff --git a/pkgs/development/python-modules/plaso/default.nix b/pkgs/development/python-modules/plaso/default.nix
new file mode 100644
index 000000000000..a4d7f73c33a9
--- /dev/null
+++ b/pkgs/development/python-modules/plaso/default.nix
@@ -0,0 +1,101 @@
+{ buildPythonPackage, fetchPypi, lib, mock, fakeredis, acstore, artifacts
+, bencode-py, certifi, cffi, cryptography, defusedxml, dfdatetime, dfvfs
+, dfwinreg, flor, future, libbde-python, libcreg-python, libesedb-python
+, libevt-python, libevtx-python, libewf-python, libfsapfs-python
+, libfsext-python, libfsfat-python, libfshfs-python, libfsntfs-python
+, libfsxfs-python, libfvde-python, libfwnt-python, libfwsi-python, liblnk-python
+, libluksde-python, libmodi-python, libmsiecf-python, libolecf-python
+, libphdi-python, libqcow-python, libregf-python, libscca-python
+, libsigscan-python, libsmdev-python, libsmraw-python, libvhdi-python
+, libvmdk-python, libvsgpt-python, libvshadow-python, libvslvm-python, lz4
+, opensearch-py, pefile, psutil, pyparsing, python-dateutil, pytsk3, pytz
+, pyxattr, pyyaml, pyzmq, redis, requests, six, xlsxwriter, yara-python }:
+buildPythonPackage rec {
+  pname = "plaso";
+  name = pname;
+  version = "20230311";
+
+  meta = with lib; {
+    description =
+      "Plaso (Plaso Langar Að Safna Öllu), or super timeline all the things, is a Python-based engine used by several tools for automatic creation of timelines";
+    platforms = platforms.all;
+    homepage = "https://github.com/log2timeline/plaso";
+    downloadPage = "https://github.com/log2timeline/plaso/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.asl20;
+  };
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-hruwIXFfKiIBG/oEjOHGQbhzJVIRNmdVcGAHitxidWQ=";
+  };
+
+  nativeCheckInputs = [ mock fakeredis ];
+
+  # Currently disabled while work continues to get the test suite
+  # to work within nix context
+  doCheck = false;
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
+}
diff --git a/pkgs/development/python-modules/pytsk3/default.nix b/pkgs/development/python-modules/pytsk3/default.nix
new file mode 100644
index 000000000000..e78c38a3543e
--- /dev/null
+++ b/pkgs/development/python-modules/pytsk3/default.nix
@@ -0,0 +1,23 @@
+{ buildPythonPackage, fetchPypi, lib }:
+buildPythonPackage rec {
+  pname = "pytsk3";
+  name = pname;
+  version = "20230125";
+
+  meta = with lib; {
+    description =
+      "Python bindings for the sleuthkit (http://www.sleuthkit.org/)";
+    platforms = platforms.all;
+    homepage = "https://github.com/py4n6/pytsk/";
+    downloadPage = "https://github.com/py4n6/pytsk/releases";
+    maintainers = with maintainers; [ jayrovacsek ];
+    license = licenses.asl20;
+  };
+
+  doCheck = false;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-RAaohJCvzGSc1Eqj6L1eiwdngiwXxQz2xomPu5YFrEI=";
+  };
+}
diff --git a/pkgs/development/python-modules/pyxattr/default.nix b/pkgs/development/python-modules/pyxattr/default.nix
index 0fe64d2bf901..4858f84b7399 100644
--- a/pkgs/development/python-modules/pyxattr/default.nix
+++ b/pkgs/development/python-modules/pyxattr/default.nix
@@ -1,25 +1,24 @@
-{ lib
-, pkgs
-, fetchPypi
-, buildPythonPackage
-}:
+{ lib, pkgs, stdenv, fetchPypi, buildPythonPackage }:
 
 buildPythonPackage rec {
-    pname = "pyxattr";
-    version = "0.8.0";
+  pname = "pyxattr";
+  version = "0.8.0";
 
-    src = fetchPypi {
-      inherit pname version;
-      hash = "sha256-e/QM7FrpPdZWEocX29Joz8Ozso2VU214hndslPomeFU=";
-    };
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-e/QM7FrpPdZWEocX29Joz8Ozso2VU214hndslPomeFU=";
+  };
 
-    # IOError: [Errno 95] Operation not supported (expected)
-    doCheck = false;
+  # IOError: [Errno 95] Operation not supported (expected)
+  doCheck = false;
 
-    buildInputs = with pkgs; [ attr ];
+  hardeningDisable = lib.optionals stdenv.isDarwin [ "strictoverflow" ];
 
-    meta = with lib; {
-      description = "A Python extension module which gives access to the extended attributes for filesystem objects available in some operating systems";
-      license = licenses.lgpl21Plus;
-    };
+  buildInputs = [ ] ++ lib.optionals stdenv.isLinux (with pkgs; [ attr ]);
+
+  meta = with lib; {
+    description =
+      "A Python extension module which gives access to the extended attributes for filesystem objects available in some operating systems";
+    license = licenses.lgpl21Plus;
+  };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2311f6b64082..119b25700729 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -36,6 +36,8 @@ self: super: with self; {
 
   acquire = callPackage ../development/python-modules/acquire { };
 
+  acstore = callPackage ../development/python-modules/acstore { };
+
   actdiag = callPackage ../development/python-modules/actdiag { };
 
   adafruit-io = callPackage ../development/python-modules/adafruit-io { };
@@ -620,6 +622,8 @@ self: super: with self; {
 
   arsenic = callPackage ../development/python-modules/arsenic { };
 
+  artifacts = callPackage ../development/python-modules/artifacts { };
+
   arviz = callPackage ../development/python-modules/arviz { };
 
   arxiv2bib = callPackage ../development/python-modules/arxiv2bib { };
@@ -2438,6 +2442,12 @@ self: super: with self; {
 
   devtools = callPackage ../development/python-modules/devtools { };
 
+  dfdatetime = callPackage ../development/python-modules/dfdatetime { };
+
+  dfvfs = callPackage ../development/python-modules/dfvfs { };
+
+  dfwinreg = callPackage ../development/python-modules/dfwinreg { };
+
   diagrams = callPackage ../development/python-modules/diagrams { };
 
   diceware = callPackage ../development/python-modules/diceware { };
@@ -2921,6 +2931,8 @@ self: super: with self; {
 
   dtlssocket = callPackage ../development/python-modules/dtlssocket { };
 
+  dtfabric = callPackage ../development/python-modules/dtfabric { };
+
   dtschema = callPackage ../development/python-modules/dtschema { };
 
   ducc0 = callPackage ../development/python-modules/ducc0 { };
@@ -3607,6 +3619,8 @@ self: super: with self; {
 
   flit-scm = callPackage ../development/python-modules/flit-scm { };
 
+  flor = callPackage ../development/python-modules/flor { };
+
   flow-record = callPackage ../development/python-modules/flow-record { };
 
   flower = callPackage ../development/python-modules/flower { };
@@ -5426,17 +5440,47 @@ self: super: with self; {
     inherit (pkgs) libasyncns;
   };
 
+  libbde-python = callPackage ../development/python-modules/libbde-python { };
+
   libcloud = callPackage ../development/python-modules/libcloud { };
 
+  libcreg-python = callPackage ../development/python-modules/libcreg-python { };
+
   libcst = callPackage ../development/python-modules/libcst { };
 
   libevdev = callPackage ../development/python-modules/libevdev { };
 
+  libesedb-python = callPackage ../development/python-modules/libesedb-python { };
+
+  libevt-python = callPackage ../development/python-modules/libevt-python { };
+
+  libevtx-python = callPackage ../development/python-modules/libevtx-python { };
+
+  libewf-python = callPackage ../development/python-modules/libewf-python { };
+
   libfdt = toPythonModule (pkgs.dtc.override {
     inherit python;
     pythonSupport = true;
   });
 
+  libfsapfs-python = callPackage ../development/python-modules/libfsapfs-python { };
+
+  libfsext-python = callPackage ../development/python-modules/libfsext-python { };
+
+  libfsfat-python = callPackage ../development/python-modules/libfsfat-python { };
+
+  libfshfs-python = callPackage ../development/python-modules/libfshfs-python { };
+
+  libfsntfs-python = callPackage ../development/python-modules/libfsntfs-python { };
+
+  libfsxfs-python = callPackage ../development/python-modules/libfsxfs-python { };
+
+  libfvde-python = callPackage ../development/python-modules/libfvde-python { };
+
+  libfwnt-python = callPackage ../development/python-modules/libfwnt-python { };
+
+  libfwsi-python = callPackage ../development/python-modules/libfwsi-python { };
+
   libgpiod = toPythonModule (pkgs.libgpiod.override {
     enablePython = true;
     python3 = python;
@@ -5453,10 +5497,16 @@ self: super: with self; {
 
   liblarch = callPackage ../development/python-modules/liblarch { };
 
+  liblnk-python = callPackage ../development/python-modules/liblnk-python { };
+
+  libluksde-python = callPackage ../development/python-modules/libluksde-python { };
+
   liblzfse = callPackage ../development/python-modules/liblzfse {
     inherit (pkgs) lzfse;
   };
 
+  libmodi-python = callPackage ../development/python-modules/libmodi-python { };
+
   libmodulemd = lib.pipe pkgs.libmodulemd [
     toPythonModule
     (p:
@@ -5511,6 +5561,19 @@ self: super: with self; {
 
   libsavitar = callPackage ../development/python-modules/libsavitar { };
 
+  libmsiecf-python = callPackage ../development/python-modules/libmsiecf-python { };
+
+  libolecf-python = callPackage ../development/python-modules/libolecf-python { };
+
+  libphdi-python = callPackage ../development/python-modules/libphdi-python { };
+
+  libqcow-python = callPackage ../development/python-modules/libqcow-python { };
+
+  libregf-python = callPackage ../development/python-modules/libregf-python { };
+
+  libscca-python = callPackage ../development/python-modules/libscca-python { };
+
+  libsigscan-python = callPackage ../development/python-modules/libsigscan-python { };
 
   libsixel = callPackage ../development/python-modules/libsixel {
     inherit (pkgs) libsixel;
@@ -5533,6 +5596,10 @@ self: super: with self; {
     (p: p.py)
   ];
 
+  libsmdev-python = callPackage ../development/python-modules/libsmdev-python { };
+
+  libsmraw-python = callPackage ../development/python-modules/libsmraw-python { };
+
   libsoundtouch = callPackage ../development/python-modules/libsoundtouch { };
 
   libthumbor = callPackage ../development/python-modules/libthumbor { };
@@ -5553,10 +5620,20 @@ self: super: with self; {
     inherit (pkgs) libversion;
   };
 
+  libvhdi-python = callPackage ../development/python-modules/libvhdi-python { };
+
   libvirt = callPackage ../development/python-modules/libvirt {
     inherit (pkgs) libvirt;
   };
 
+  libvmdk-python = callPackage ../development/python-modules/libvmdk-python { };
+
+  libvsgpt-python = callPackage ../development/python-modules/libvsgpt-python { };
+
+  libvshadow-python = callPackage ../development/python-modules/libvshadow-python { };
+
+  libvslvm-python = callPackage ../development/python-modules/libvslvm-python { };
+
   libxml2 = (toPythonModule (pkgs.libxml2.override {
     pythonSupport = true;
     inherit python;
@@ -7524,6 +7601,8 @@ self: super: with self; {
 
   plaid-python = callPackage ../development/python-modules/plaid-python { };
 
+  plaso = callPackage ../development/python-modules/plaso { };
+
   plantuml = callPackage ../development/python-modules/plantuml { };
 
   plantuml-markdown = callPackage ../development/python-modules/plantuml-markdown {
@@ -7842,6 +7921,8 @@ self: super: with self; {
 
   pxml = callPackage ../development/python-modules/pxml { };
 
+  pytsk3 = callPackage ../development/python-modules/pytsk3 { };
+
   py-air-control = callPackage ../development/python-modules/py-air-control { };
 
   py-air-control-exporter = callPackage ../development/python-modules/py-air-control-exporter { };
