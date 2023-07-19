From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.keyframed: init at 0.3.14
Date: Wed, 19 Jul 2023 18:11:23 +0000
Message-ID: <244394.patch.02008ba393f9@nixpkgs.nixlore.dev>
In-Reply-To: <244394@nixpkgs.nixlore.dev>
References: <244394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244394/commits/02008ba393f9c13d1c62cb00954df70006f74721
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keyframed/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/keyframed/default.nix

diff --git a/pkgs/development/python-modules/keyframed/default.nix b/pkgs/development/python-modules/keyframed/default.nix
new file mode 100644
index 000000000000..c1f8618d9abe
--- /dev/null
+++ b/pkgs/development/python-modules/keyframed/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+, sortedcontainers
+, omegaconf
+, matplotlib
+
+, pytestCheckHook
+, loguru
+}:
+
+buildPythonPackage rec {
+  pname = "keyframed";
+  version = "0.3.14";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "dmarx";
+    repo = "keyframed";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-GjuTYmDI/l2H8g/yqJbZVmj4cwgxdDd7gqi0Un5B85U=";
+  };
+
+  propagatedBuildInputs = [
+    sortedcontainers
+    omegaconf
+    matplotlib
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    loguru
+  ];
+
+  pythonImportsCheck = [
+    "keyframed"
+  ];
+
+  meta = {
+    homepage = "https://github.com/dmarx/keyframed";
+    description = "Simple, expressive datatypes for manipulating parameter curves";
+    changelog = "https://github.com/dmarx/keyframed/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d45154cbc8ea..e3bf3beeee6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5581,6 +5581,8 @@ self: super: with self; {
 
   keyboard = callPackage ../development/python-modules/keyboard { };
 
+  keyframed = callPackage ../development/python-modules/keyframed { };
+
   keyring = callPackage ../development/python-modules/keyring { };
 
   keyrings-cryptfile = callPackage ../development/python-modules/keyrings-cryptfile { };
