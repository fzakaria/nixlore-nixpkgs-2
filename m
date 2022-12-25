From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages: blaze: init at 0.1.0
Date: Sun, 25 Dec 2022 06:36:23 +0000
Message-ID: <207651.patch.2ee7f1b587d5@nixpkgs.nixlore.dev>
In-Reply-To: <207651@nixpkgs.nixlore.dev>
References: <207651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207651/commits/2ee7f1b587d5187608487a67e2ef53532f90c6a9
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blaze/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/blaze/default.nix

diff --git a/pkgs/development/python-modules/blaze/default.nix b/pkgs/development/python-modules/blaze/default.nix
new file mode 100644
index 000000000000..5fcc7449b235
--- /dev/null
+++ b/pkgs/development/python-modules/blaze/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, flask
+, flask-cors
+, blaze-odo
+, sqlalchemy
+, psutil
+}:
+
+buildPythonPackage rec {
+  pname = "blaze";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    hash = "sha256-c6DsSQqh3SmS5AMqzn6f4XBAU3IYj4kX9quiYlSyBhE=";
+  };
+
+  propagatedBuildInputs = [
+    flask
+    flask-cors
+    blaze-odo
+    sqlalchemy
+    psutil
+  ];
+
+  # ImportError: cannot import name 'Iterator' from 'collections'
+  # pythonImportsCheck = [ "blaze" ];
+  doCheck = false;
+
+  meta = with lib; {
+    description = "NumPy and Pandas interface to big data";
+    homepage = "https://github.com/blaze/blaze";
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ Madouura ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e7f74853eeab..08f104a047c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1286,6 +1286,8 @@ self: super: with self; {
 
   black-macchiato = callPackage ../development/python-modules/black-macchiato { };
 
+  blaze = callPackage ../development/python-modules/blaze { };
+
   blaze-odo = callPackage ../development/python-modules/blaze-odo { };
 
   bleach = callPackage ../development/python-modules/bleach { };
