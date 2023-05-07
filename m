From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.oelint-parser: init at 2.10.5
Date: Sun, 07 May 2023 19:19:36 +0000
Message-ID: <230566.patch.9c5265ea2d47@nixpkgs.nixlore.dev>
In-Reply-To: <230566@nixpkgs.nixlore.dev>
References: <230566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230566/commits/9c5265ea2d47449985aa93db76db5f400db157b9
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 .../python-modules/oelint-parser/default.nix  | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/oelint-parser/default.nix

diff --git a/pkgs/development/python-modules/oelint-parser/default.nix b/pkgs/development/python-modules/oelint-parser/default.nix
new file mode 100644
index 000000000000..7dc2c910cc3d
--- /dev/null
+++ b/pkgs/development/python-modules/oelint-parser/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pythonRelaxDepsHook
+, regex
+, pytestCheckHook
+, pytest-cov
+, pytest-forked
+, pytest-random-order
+, pytest-socket
+, pytest-sugar
+}:
+
+buildPythonPackage rec {
+  pname = "oelint-parser";
+  version = "2.10.5";
+
+  src = fetchFromGitHub {
+    owner = "priv-kweihmann";
+    repo = pname;
+    rev = version;
+    hash = "sha256-gB4+oo3zcOLK4M7hIOalxp13g18qRtN4iPwPGcly920=";
+  };
+
+  disabled = pythonOlder "3.7";
+
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
+  pythonRelaxDeps = true;
+
+  propagatedBuildInputs = [ regex ];
+
+  checkInputs = [
+    pytest-cov
+    pytest-forked
+    pytest-random-order
+    pytest-socket
+    pytest-sugar
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "oelint_parser" ];
+
+  meta = with lib; {
+    description = "Alternative parser for bitbake recipes";
+    homepage = "https://github.com/priv-kweihmann/oelint-parser";
+    changelog = "https://github.com/priv-kweihmann/oelint-parser/releases/tag/${version}";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ christoph-heiss ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69def0df2c98..2b540e88aca6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6999,6 +6999,8 @@ self: super: with self; {
 
   odp-amsterdam = callPackage ../development/python-modules/odp-amsterdam { };
 
+  oelint-parser = callPackage ../development/python-modules/oelint-parser { };
+
   offtrac = callPackage ../development/python-modules/offtrac { };
 
   ofxclient = callPackage ../development/python-modules/ofxclient { };
