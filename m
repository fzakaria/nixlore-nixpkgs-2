From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.pytest-rng: init at 1.0.0
Date: Mon, 15 Aug 2022 15:57:59 +0000
Message-ID: <186807.patch.3cedacd55fab@nixpkgs.nixlore.dev>
In-Reply-To: <186807@nixpkgs.nixlore.dev>
References: <186807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186807/commits/3cedacd55fab022d1f7058765f2c459263a93642
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-rng/default.nix     | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-rng/default.nix

diff --git a/pkgs/development/python-modules/pytest-rng/default.nix b/pkgs/development/python-modules/pytest-rng/default.nix
new file mode 100644
index 000000000000..da4107f80f9d
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-rng/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-rng";
+  version = "1.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-nZ7pZVckZ1YHITP/m5kFiPKPEtPoA1fK2VnvCwWu2fo=";
+  };
+
+  builtInputs = [ pytest ];
+
+  nativeBuiltInputs = [ pytest ];
+
+  propagatedBuiltInputs = [ pytest ];
+
+  meta = with lib; {
+    description = "Fixtures for seeding tests and making randomness reproducible";
+    homepage = "https://www.nengo.ai/pytest-rng";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae815ad17a38..12b234d92062 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8578,6 +8578,8 @@ in {
 
   pytest-resource-path = callPackage ../development/python-modules/pytest-resource-path { };
 
+  pytest-rng = callPackage ../development/python-modules/pytest-rng { };
+
   pytest-runner = callPackage ../development/python-modules/pytest-runner { };
 
   pytest-sanic = callPackage ../development/python-modules/pytest-sanic {
