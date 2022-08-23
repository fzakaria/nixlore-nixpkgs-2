From: "Soham Sen" <contact@sohamsen.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python3-msrplib: init at 0.20.1
Date: Tue, 23 Aug 2022 12:41:53 +0000
Message-ID: <188018.patch.daa501d061e7@nixpkgs.nixlore.dev>
In-Reply-To: <188018@nixpkgs.nixlore.dev>
References: <188018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188018/commits/daa501d061e7944a489a125a182103a42e08330f
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python3-msrplib/default.nix               | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/python3-msrplib/default.nix

diff --git a/pkgs/development/python-modules/python3-msrplib/default.nix b/pkgs/development/python-modules/python3-msrplib/default.nix
new file mode 100644
index 000000000000..223670c15aa1
--- /dev/null
+++ b/pkgs/development/python-modules/python3-msrplib/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, pythonOlder
+, buildPythonPackage
+, fetchFromGitHub
+, python3-application
+, python3-eventlib
+, python3-gnutls
+, twisted
+}:
+
+buildPythonPackage rec {
+  pname = "python3-msrplib";
+  version = "0.21.0";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-rjkg6iRvnokNikd2UAyngKuS2tkeKmGdu4Uvw5lvcys=";
+  };
+
+  propagatedBuildInputs = [
+    python3-application
+    python3-eventlib
+    python3-gnutls
+    twisted
+  ];
+
+  pythonImportsCheck = [ "msrplib" ];
+
+  meta = with lib; {
+    description = "MSRP (RFC4975) client library";
+    homepage = "https://github.com/AGProjects/python3-msrplib";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ yureien ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c623e8dff792..acc621569c7f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8708,6 +8708,8 @@ in {
 
   python3-gnutls = callPackage ../development/python-modules/python3-gnutls { };
 
+  python3-msrplib = callPackage ../development/python-modules/python3-msrplib { };
+
   python3-openid = callPackage ../development/python-modules/python3-openid { };
 
   python-awair = callPackage ../development/python-modules/python-awair { };
