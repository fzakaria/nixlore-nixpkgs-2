From: "snicket2100" <57048005+snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ndeflib: init at 0.3.3
Date: Thu, 02 Mar 2023 22:35:22 +0000
Message-ID: <219251.patch.cc66bcdbcb82@nixpkgs.nixlore.dev>
In-Reply-To: <219251@nixpkgs.nixlore.dev>
References: <219251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219251/commits/cc66bcdbcb82e12d0055abefde3f7b3949c53751
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ndeflib/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/ndeflib/default.nix

diff --git a/pkgs/development/python-modules/ndeflib/default.nix b/pkgs/development/python-modules/ndeflib/default.nix
new file mode 100644
index 000000000000..32bacc233838
--- /dev/null
+++ b/pkgs/development/python-modules/ndeflib/default.nix
@@ -0,0 +1,36 @@
+{ buildPythonPackage
+, fetchPypi
+, fetchpatch
+, lib
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "ndeflib";
+  version = "0.3.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-HVaChVi5sW8oIqQFGCQ0Y0e2at9TIOqGBwdItvJFSog";
+  };
+
+  patches = [
+    # test reliability fix made after version 0.3.3, but 0.3.3 is the last one in pypi
+    (fetchpatch {
+      name = "struct.unpack_from-exception-message-has-changed";
+      url = "https://github.com/nfcpy/ndeflib/commit/f9e40f436ef0543148ae227c9e8a46b17e2ffc98.patch";
+      hash = "sha256-3uHy/1KsQJ0ERaKmLNbUhM1K+oMawwLTjfsihoSIIFI=";
+    })
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "NFC Data Exchange Format decoder and encoder";
+    homepage = "https://github.com/nfcpy/ndeflib";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [
+      snicket2100
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 259f5de93347..af773f6c82c2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6314,6 +6314,8 @@ self: super: with self; {
 
   nclib = callPackage ../development/python-modules/nclib { };
 
+  ndeflib = callPackage ../development/python-modules/ndeflib { };
+
   ndg-httpsclient = callPackage ../development/python-modules/ndg-httpsclient { };
 
   ndjson = callPackage ../development/python-modules/ndjson { };
