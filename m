From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyalpm: init at 0.10.6
Date: Sat, 08 Jul 2023 18:21:53 +0000
Message-ID: <242319.patch.afaa4411e0db@nixpkgs.nixlore.dev>
In-Reply-To: <242319@nixpkgs.nixlore.dev>
References: <242319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242319/commits/afaa4411e0db764f09a7471719bd3b1aecefb38e
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyalpm/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyalpm/default.nix

diff --git a/pkgs/development/python-modules/pyalpm/default.nix b/pkgs/development/python-modules/pyalpm/default.nix
new file mode 100644
index 000000000000..b103c285a1f8
--- /dev/null
+++ b/pkgs/development/python-modules/pyalpm/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, libarchive
+, pacman
+, pkgconfig
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "pyalpm";
+  version = "0.10.6";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-mebsc7jEa7EkZgE/Io+DHuDRjoq2ZLkaAcKjxA3gfH8=";
+  };
+
+  nativeBuildInputs = [
+    pkgconfig
+    setuptools
+  ];
+
+  buildInputs = [
+    libarchive
+    pacman
+  ];
+
+  pythonImportsCheck = [ "pyalpm" "pycman" ];
+
+  meta = with lib; {
+    description = "Libalpm bindings for Python 3";
+    homepage = "https://gitlab.archlinux.org/archlinux/pyalpm/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ samlukeyes123 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 919ef010c48f..82a5f7aa5f11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8409,6 +8409,8 @@ self: super: with self; {
 
   pyalgotrade = callPackage ../development/python-modules/pyalgotrade { };
 
+  pyalpm = callPackage ../development/python-modules/pyalpm { };
+
   pyamg = callPackage ../development/python-modules/pyamg { };
 
   pyaml = callPackage ../development/python-modules/pyaml { };
