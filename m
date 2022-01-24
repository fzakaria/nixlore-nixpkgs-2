From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.varname: init at 0.8.1
Date: Mon, 24 Jan 2022 20:32:56 +0000
Message-ID: <156598.patch.c22bd657e308@nixpkgs.nixlore.dev>
In-Reply-To: <156598@nixpkgs.nixlore.dev>
References: <156598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156598/commits/c22bd657e3083bf2c61a74a8963bb780c2d919ac
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/varname/default.nix        | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/varname/default.nix

diff --git a/pkgs/development/python-modules/varname/default.nix b/pkgs/development/python-modules/varname/default.nix
new file mode 100644
index 000000000000..592130f2c2b3
--- /dev/null
+++ b/pkgs/development/python-modules/varname/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, poetry-core
+, asttokens
+, executing
+, pure-eval
+}:
+
+buildPythonPackage rec {
+  pname = "varname";
+  version = "0.8.1";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Bvj6bn2wqYl62l4JbquV+cLjgR5p56KfdHUX5Dd/PSs=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "poetry.masonry.api" "poetry.core.masonry.api"
+  '';
+
+  buildInputs = [ poetry-core ];
+  propagatedBuildInputs = [
+    asttokens
+    executing
+    pure-eval
+  ];
+
+  pythonImportsCheck = [ "varname" ];
+
+  meta = with lib; {
+    description = "Reactive logging";
+    homepage = "https://github.com/pwwang/python-varname";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea40552db75b..d0cc47eea822 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10179,6 +10179,8 @@ in {
 
   varint = callPackage ../development/python-modules/varint { };
 
+  varname = callPackage ../development/python-modules/varname { };
+
   vcrpy = callPackage ../development/python-modules/vcrpy { };
 
   vcver = callPackage ../development/python-modules/vcver { };
