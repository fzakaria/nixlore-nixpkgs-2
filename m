From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages: blaze-odo: init at 0.5.0
Date: Sun, 25 Dec 2022 06:36:22 +0000
Message-ID: <207651.patch.a18723027c1d@nixpkgs.nixlore.dev>
In-Reply-To: <207651@nixpkgs.nixlore.dev>
References: <207651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207651/commits/a18723027c1d32558937db3c0bf0216d0364ae05
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blaze-odo/default.nix      | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/blaze-odo/default.nix

diff --git a/pkgs/development/python-modules/blaze-odo/default.nix b/pkgs/development/python-modules/blaze-odo/default.nix
new file mode 100644
index 000000000000..773f43ffa565
--- /dev/null
+++ b/pkgs/development/python-modules/blaze-odo/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pandas
+, datashape
+, networkx
+, toolz
+}:
+
+buildPythonPackage rec {
+  pname = "blaze-odo";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "blaze";
+    repo = "odo";
+    rev = version;
+    hash = "sha256-TYw6Ncc6MKYWU8FwpFk8ZEiqBuL8H8kqD/jndyF8eow=";
+  };
+
+  propagatedBuildInputs = [
+    pandas
+    datashape
+    networkx
+    toolz
+  ];
+
+  # ImportError: cannot import name 'Iterator' from 'collections'
+  # pythonImportsCheck = [ "odo" ];
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Data migration for the Blaze project";
+    homepage = "https://github.com/blaze/odo";
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ Madouura ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 45e4fd4b45b7..e7f74853eeab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1286,6 +1286,8 @@ self: super: with self; {
 
   black-macchiato = callPackage ../development/python-modules/black-macchiato { };
 
+  blaze-odo = callPackage ../development/python-modules/blaze-odo { };
+
   bleach = callPackage ../development/python-modules/bleach { };
 
   bleach-allowlist = callPackage ../development/python-modules/bleach-allowlist { };
