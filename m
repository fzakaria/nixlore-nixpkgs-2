From: "Soham Sen" <contact@sohamsen.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python3-otr: init at 2.0.1
Date: Tue, 23 Aug 2022 12:26:54 +0000
Message-ID: <188015.patch.86f70adbade9@nixpkgs.nixlore.dev>
In-Reply-To: <188015@nixpkgs.nixlore.dev>
References: <188015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188015/commits/86f70adbade9ab610eef27f8f179b01d23abf8ae
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python3-otr/default.nix    | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/python3-otr/default.nix

diff --git a/pkgs/development/python-modules/python3-otr/default.nix b/pkgs/development/python-modules/python3-otr/default.nix
new file mode 100644
index 000000000000..b3607addc3be
--- /dev/null
+++ b/pkgs/development/python-modules/python3-otr/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, isPy3k
+, fetchFromGitHub
+, fetchpatch
+, buildPythonPackage
+, gmpy2
+, zope_interface
+, python3-application
+, cryptography
+}:
+
+buildPythonPackage rec {
+  pname = "python3-otr";
+  version = "2.0.1";
+
+  disabled = !isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-XsJQIRZj04TkoWIddOc0evXwNFP/IYF/z/nO7mC0aVY=";
+  };
+
+  patches = [
+    # Apply bugfix commit that is not yet part of a release
+    (fetchpatch {
+      name = "fix-requirements.patch";
+      url = "https://github.com/AGProjects/python3-otr/commit/fbb42e3d288f693b6b2b55cbed327f8b475e937e.patch";
+      sha256 = "sha256-xoqKmLPU3es8exHvnn9n9DZdMaZ/BZ4MZsAiCy0Isks=";
+    })
+    (fetchpatch {
+      name = "fix-secret-bytes.patch";
+      url = "https://github.com/AGProjects/python3-otr/commit/c5f84a575166794e65611a13a83a0ed3fcd06279.patch";
+      sha256 = "sha256-KBpRMeJdrg5RkoMys6zsxyXDemPySRSMZj4/5qAA6w8=";
+    })
+  ];
+
+  propagatedBuildInputs = [ gmpy2 zope_interface python3-application cryptography ];
+
+  pythonImportsCheck = [ "otr" ];
+
+  meta = with lib; {
+    description = "Off-The-Record Messaging protocol implementation for Python";
+    homepage = "https://github.com/AGProjects/python3-otr";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ yureien ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c623e8dff792..7691908be6d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8710,6 +8710,8 @@ in {
 
   python3-openid = callPackage ../development/python-modules/python3-openid { };
 
+  python3-otr = callPackage ../development/python-modules/python3-otr { };
+
   python-awair = callPackage ../development/python-modules/python-awair { };
 
   python3-saml = callPackage ../development/python-modules/python3-saml { };
