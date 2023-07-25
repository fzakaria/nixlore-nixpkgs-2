From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.bitvector-for-humans: init at v0.14.1
Date: Tue, 25 Jul 2023 16:18:26 +0000
Message-ID: <245412.patch.fd182c51aa1e@nixpkgs.nixlore.dev>
In-Reply-To: <245412@nixpkgs.nixlore.dev>
References: <245412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245412/commits/fd182c51aa1e45d31be00d8ea7ae787e6579c05d
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bitvector-for-humans/default.nix          | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/bitvector-for-humans/default.nix

diff --git a/pkgs/development/python-modules/bitvector-for-humans/default.nix b/pkgs/development/python-modules/bitvector-for-humans/default.nix
new file mode 100644
index 000000000000..3ce2e19b5f53
--- /dev/null
+++ b/pkgs/development/python-modules/bitvector-for-humans/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, poetry-core
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  name = "bitvector-for-humans";
+  version = "0.14.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "JnyJny";
+    repo = "bitvector";
+    rev = "refs/tags/${version}";
+    hash = "sha256-GVTRD83tq/Hea53US4drOD5ruoYCLTVd24aZOSdDsSo=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+    --replace "poetry.masonry" "poetry.core.masonry"
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "bitvector" ];
+
+  meta = {
+    homepage = "https://github.com/JnyJny/bitvector";
+    description = "Bit Vector for Humans™";
+    changelog = "https://github.com/JnyJny/bitvector/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ swflint ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e2f1691e5815..fd6e42b60a9e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1386,6 +1386,8 @@ self: super: with self; {
 
   bitvavo-aio = callPackage ../development/python-modules/bitvavo-aio { };
 
+  bitvector-for-humans = callPackage ../development/python-modules/bitvector-for-humans { };
+
   bizkaibus = callPackage ../development/python-modules/bizkaibus { };
 
   bjoern = callPackage ../development/python-modules/bjoern { };
