From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.rich-click: init at 1.5.2
Date: Sun, 18 Sep 2022 16:58:02 +0000
Message-ID: <191817.patch.2ba8420c4027@nixpkgs.nixlore.dev>
In-Reply-To: <191817@nixpkgs.nixlore.dev>
References: <191817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191817/commits/2ba8420c4027ea87f05fc2f5c496ace6636340ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rich-click/default.nix     | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/rich-click/default.nix

diff --git a/pkgs/development/python-modules/rich-click/default.nix b/pkgs/development/python-modules/rich-click/default.nix
new file mode 100644
index 000000000000..4b6f8b4874c8
--- /dev/null
+++ b/pkgs/development/python-modules/rich-click/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, buildPythonPackage
+, click
+, fetchFromGitHub
+, pythonOlder
+, rich
+, typer
+}:
+
+buildPythonPackage rec {
+  pname = "rich-click";
+  version = "1.5.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "ewels";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-eW5CR7ReVsFLJ09F4EUQbvFB+GdlnTay0bX4NNLQ0xo=";
+  };
+
+  propagatedBuildInputs = [
+    click
+    rich
+  ];
+
+  passthru.optional-dependencies = {
+    typer = [
+      typer
+    ];
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "typer>=0.4,<0.6" "typer>=0.4"
+  '';
+
+  # Module has no test
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "rich_click"
+  ];
+
+  meta = with lib; {
+    description = "Module to format click help output nicely with rich";
+    homepage = "https://github.com/ewels/rich-click";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d7e6e75901f2..064f7d43a90d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9611,6 +9611,8 @@ in {
 
   rich = callPackage ../development/python-modules/rich { };
 
+  rich-click = callPackage ../development/python-modules/rich-click { };
+
   rich-rst = callPackage ../development/python-modules/rich-rst { };
 
   rig = callPackage ../development/python-modules/rig { };
