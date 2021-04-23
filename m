From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mung: init at unstable-2022-07-10
Date: Fri, 23 Apr 2021 22:42:04 +0000
Message-ID: <120472.patch.ed68fa60fba4@nixpkgs.nixlore.dev>
In-Reply-To: <120472@nixpkgs.nixlore.dev>
References: <120472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120472/commits/ed68fa60fba4c00c701c0d38f13d9aed0316d26b
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mung/default.nix           | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/mung/default.nix

diff --git a/pkgs/development/python-modules/mung/default.nix b/pkgs/development/python-modules/mung/default.nix
new file mode 100644
index 000000000000..2ec14dc4c91d
--- /dev/null
+++ b/pkgs/development/python-modules/mung/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, lxml
+, matplotlib
+, midiutil
+, numpy
+, pytestCheckHook
+, scikitimage
+, scikit-learn
+}:
+let
+  rev = "8d0ce91d831b0592c111ddb38fc9aa8eba130ed2";
+in
+buildPythonPackage {
+  pname = "mung";
+  version = "unstable-2022-07-10";
+
+  src = fetchFromGitHub {
+    owner = "OMR-Research";
+    repo = "mung";
+    inherit rev;
+    hash = "sha256-QzCkB9Wj4dTPuMCMweFw6IsSwBBzV0Nfx7+VX7Plnio=";
+  };
+
+  format = "setuptools";
+
+  propagatedBuildInputs = [
+    lxml
+    numpy
+    scikitimage
+    scikit-learn
+    matplotlib
+    midiutil
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Music Notation Graph: a data model for optical music recognition";
+    homepage = "https://github.com/OMR-Research/mung";
+    changelog = "https://github.com/OMR-Research/mung/blob/${rev}/CHANGES.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ piegames ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a3b2968e8974..5f4d75cef659 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6426,6 +6426,8 @@ self: super: with self; {
 
   munch = callPackage ../development/python-modules/munch { };
 
+  mung = callPackage ../development/python-modules/mung { };
+
   munkres = callPackage ../development/python-modules/munkres { };
 
   murmurhash = callPackage ../development/python-modules/murmurhash { };
