From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python310Packages.meshzoo: init at 0.9.11
Date: Mon, 15 Aug 2022 08:31:31 +0000
Message-ID: <186765.patch.db2edbc81fe9@nixpkgs.nixlore.dev>
In-Reply-To: <186765@nixpkgs.nixlore.dev>
References: <186765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186765/commits/db2edbc81fe9f8e0cffe207096d8281aa530c30a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meshzoo/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/meshzoo/default.nix

diff --git a/pkgs/development/python-modules/meshzoo/default.nix b/pkgs/development/python-modules/meshzoo/default.nix
new file mode 100644
index 000000000000..44932098e893
--- /dev/null
+++ b/pkgs/development/python-modules/meshzoo/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchurl
+, buildPythonPackage
+, x21
+, kgt
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "meshzoo";
+  version = "0.9.11";
+  format = "wheel";
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/67/b8/7b9754f15b8a26665787e8ee276e721dbe5bb1991f2c8ac02443004c5460/meshzoo-0.9.11-py3-none-any.whl";
+    sha256 = "sha256-3FM+lqNzwnTxEQKFQADSd26CY3TcxKIXURO5K4z/Gdo=";
+  };
+
+  propagatedBuildInputs = [
+    kgt
+    numpy
+    x21
+  ];
+
+  pythonImportsCheck = [ "meshzoo" ];
+
+  meta = with lib; {
+    description = "Collection of explicitly constructed meshes";
+    homepage = "https://github.com/meshpro/meshzoo";
+    # Unspecified license therefore unfree
+    # https://github.com/meshpro/meshzoo/issues/94
+    license = licenses.unfree;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 688648580d31..ecb686aba5c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5509,6 +5509,8 @@ in {
 
   meshtastic = callPackage ../development/python-modules/meshtastic { };
 
+  meshzoo = callPackage ../development/python-modules/meshzoo { };
+
   meson = toPythonModule ((pkgs.meson.override { python3 = python; }).overrideAttrs
     (oldAttrs: { # We do not want the setup hook in Python packages because the build is performed differently.
       setupHook = null;
