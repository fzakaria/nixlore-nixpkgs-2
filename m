From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python3Packages.pyinstaller-hooks-contrib: init at 2021.2
Date: Mon, 05 Jul 2021 17:06:18 +0000
Message-ID: <129344.patch.55e9455e167a@nixpkgs.nixlore.dev>
In-Reply-To: <129344@nixpkgs.nixlore.dev>
References: <129344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129344/commits/55e9455e167a3be8e905de12e136de47164ef5f3
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyinstaller-hooks-contrib/default.nix      | 18 ++++++++++++++++++
 pkgs/top-level/python-packages.nix             |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix

diff --git a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
new file mode 100644
index 000000000000..8bdd2fb80cea
--- /dev/null
+++ b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
@@ -0,0 +1,18 @@
+{ lib, fetchPypi, python3Packages }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "pyinstaller-hooks-contrib";
+  version = "2021.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-f10GibMNowkhSfxTaoNalARayMnw5t+yOsFxiQ9eqPI=";
+  };
+
+  meta = with lib; {
+    description = "Community maintained hooks for PyInstaller";
+    homepage = "https://github.com/pyinstaller/pyinstaller-hooks-contrib";
+    license = with licenses; [ asl20 gpl2Plus ];
+    maintainers = with maintainers; [ kranzes ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96d7dd28e8e5..f4b50c1b4d51 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5335,6 +5335,8 @@ in {
 
   pyisy = callPackage ../development/python-modules/pyisy { };
 
+  pyinstaller-hooks-contrib = callPackage ../development/python-modules/pyinstaller-hooks-contrib { };
+
   pykrakenapi = callPackage ../development/python-modules/pykrakenapi { };
 
   pynndescent = callPackage ../development/python-modules/pynndescent { };
