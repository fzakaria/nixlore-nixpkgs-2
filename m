From: "icyrockcom" <icyrock.com@icyrock.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.datetime: init at 5.1
Date: Wed, 08 Feb 2023 22:22:57 +0000
Message-ID: <215393.patch.e076d0af227c@nixpkgs.nixlore.dev>
In-Reply-To: <215393@nixpkgs.nixlore.dev>
References: <215393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215393/commits/e076d0af227c3a8ecc912bf10c0d0932f4444b3f
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datetime/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/datetime/default.nix

diff --git a/pkgs/development/python-modules/datetime/default.nix b/pkgs/development/python-modules/datetime/default.nix
new file mode 100644
index 000000000000..a179d031da04
--- /dev/null
+++ b/pkgs/development/python-modules/datetime/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, pytz
+, zope_interface
+}:
+
+buildPythonPackage rec {
+  pname = "datetime";
+  version = "5.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "zopefoundation";
+    repo = "datetime";
+    rev = "refs/tags/${version}";
+    hash = "sha256-5H7s2y/2zsQC3Azs1yakotO8ZVLCRV8yPahbX09C5L8=";
+  };
+
+  propagatedBuildInputs = [
+    pytz
+    zope_interface
+  ];
+
+  pythonImportsCheck = [
+    "DateTime"
+  ];
+
+  meta = with lib; {
+    description = "DateTime data type, as known from Zope";
+    homepage = "https://github.com/zopefoundation/DateTime";
+    changelog = "https://github.com/zopefoundation/DateTime/releases/tag/${version}";
+    license = licenses.zpl21;
+    maintainers = with maintainers; [ icyrockcom ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59ba133e117d..8553fd941309 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2312,6 +2312,8 @@ self: super: with self; {
 
   dateparser = callPackage ../development/python-modules/dateparser { };
 
+  datetime = callPackage ../development/python-modules/datetime { };
+
   dateutils = callPackage ../development/python-modules/dateutils { };
 
   datrie = callPackage ../development/python-modules/datrie { };
