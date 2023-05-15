From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/46] libqcow-python: init at 20221124
Date: Mon, 15 May 2023 13:31:22 +0000
Message-ID: <232046.patch.79613fd777b8@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/79613fd777b8dc5e1d5ecc962508d24a25a21fe6
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libqcow-python/default.nix | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/libqcow-python/default.nix

diff --git a/pkgs/development/python-modules/libqcow-python/default.nix b/pkgs/development/python-modules/libqcow-python/default.nix
new file mode 100644
index 000000000000..f2f78c8e2f84
--- /dev/null
+++ b/pkgs/development/python-modules/libqcow-python/default.nix
@@ -0,0 +1,23 @@
+{ buildPythonPackage, fetchPypi, lib, zlib }:
+
+buildPythonPackage rec {
+  pname = "libqcow-python";
+
+  version = "20221124";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-p0CdNcT3t2KdiTp1g00gw9tsxmuoKXInfyQBhg+64nI=";
+  };
+
+  buildInputs = [ zlib ];
+
+  meta = with lib; {
+    description = "Python bindings module for libqcow";
+    downloadPage = "https://github.com/libyal/libqcow/releases";
+    homepage = "https://github.com/libyal/libqcow/";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8186a3ce302d..b01707302f90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5706,6 +5706,8 @@ self: super: with self; {
 
   libphdi-python = callPackage ../development/python-modules/libphdi-python { };
 
+  libqcow-python = callPackage ../development/python-modules/libqcow-python { };
+
 
   libsixel = callPackage ../development/python-modules/libsixel {
     inherit (pkgs) libsixel;
