From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/46] dfvfs: init at 20221224
Date: Mon, 15 May 2023 13:31:35 +0000
Message-ID: <232046.patch.4144c7f6f381@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/4144c7f6f3814f961638017dfb5fe2bcda0f5c38
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dfvfs/default.nix          | 87 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/dfvfs/default.nix

diff --git a/pkgs/development/python-modules/dfvfs/default.nix b/pkgs/development/python-modules/dfvfs/default.nix
new file mode 100644
index 000000000000..774df47d7c1b
--- /dev/null
+++ b/pkgs/development/python-modules/dfvfs/default.nix
@@ -0,0 +1,87 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, cffi
+, cryptography
+, dfdatetime
+, dtfabric
+, libbde-python
+, libewf-python
+, libfsapfs-python
+, libfsext-python
+, libfsfat-python
+, libfshfs-python
+, libfsntfs-python
+, libfsxfs-python
+, libfvde-python
+, libfwnt-python
+, libluksde-python
+, libmodi-python
+, libphdi-python
+, libqcow-python
+, libsigscan-python
+, libsmdev-python
+, libsmraw-python
+, libvhdi-python
+, libvmdk-python
+, libvsgpt-python
+, libvshadow-python
+, libvslvm-python
+, pytsk3
+, pyxattr
+, pyyaml
+}:
+
+buildPythonPackage rec {
+  pname = "dfvfs";
+
+  version = "20221224";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-IxkoXVDUztPKf+m3UxLLxneUuPgTBvkikTyButPIKeA=";
+  };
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
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "dfVFS, or Digital Forensics Virtual File System, provides read-only access to file-system objects from various storage media types and file formats";
+    downloadPage = "https://github.com/log2timeline/dfvfs/releases";
+    homepage = "https://github.com/log2timeline/dfvfs";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4c240ae6d304..7b31231059ea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2480,6 +2480,8 @@ self: super: with self; {
 
   dfdatetime = callPackage ../development/python-modules/dfdatetime { };
 
+  dfvfs = callPackage ../development/python-modules/dfvfs { };
+
   dfwinreg = callPackage ../development/python-modules/dfwinreg { };
 
   diagrams = callPackage ../development/python-modules/diagrams { };
