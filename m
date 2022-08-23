From: "Soham Sen" <contact@sohamsen.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python3-xcaplib: init at 2.0.1
Date: Tue, 23 Aug 2022 12:50:59 +0000
Message-ID: <188021.patch.59c14956a28a@nixpkgs.nixlore.dev>
In-Reply-To: <188021@nixpkgs.nixlore.dev>
References: <188021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188021/commits/59c14956a28abbc0eed53b3d54b10bc5ba6fe8ca
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python3-xcaplib/default.nix               | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/python3-xcaplib/default.nix

diff --git a/pkgs/development/python-modules/python3-xcaplib/default.nix b/pkgs/development/python-modules/python3-xcaplib/default.nix
new file mode 100644
index 000000000000..56d1554ad97c
--- /dev/null
+++ b/pkgs/development/python-modules/python3-xcaplib/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, pythonOlder
+, buildPythonPackage
+, fetchFromGitHub
+, gevent
+, lxml
+, python3-application
+, python3-eventlib
+, twisted
+}:
+
+buildPythonPackage rec {
+  pname = "python3-xcaplib";
+  version = "2.0.1";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-tIHDkseFkLqrdXFPSemYfOMRRhNcqJxCgMSr2xkI/DA=";
+  };
+
+  propagatedBuildInputs = [
+    gevent
+    lxml
+    python3-application
+    python3-eventlib
+    twisted
+  ];
+
+  pythonImportsCheck = [ "xcaplib" ];
+
+  meta = with lib; {
+    description = "XCAP (RFC4825) client library";
+    homepage = "https://github.com/AGProjects/python3-xcaplib";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ yureien ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c623e8dff792..e1c613ad0fb7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8714,6 +8714,8 @@ in {
 
   python3-saml = callPackage ../development/python-modules/python3-saml { };
 
+  python3-xcaplib = callPackage ../development/python-modules/python3-xcaplib { };
+
   python-axolotl = callPackage ../development/python-modules/python-axolotl { };
 
   python-axolotl-curve25519 = callPackage ../development/python-modules/python-axolotl-curve25519 { };
