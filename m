From: "s1341" <github@shmarya.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.openapi-codec: init at 1.3.2
Date: Tue, 09 May 2023 14:48:27 +0000
Message-ID: <230886.patch.10adcba2ebf9@nixpkgs.nixlore.dev>
In-Reply-To: <230886@nixpkgs.nixlore.dev>
References: <230886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230886/commits/10adcba2ebf9ccdb1a320b8942ac477b8c7bfe47
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openapi-codec/default.nix  | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/openapi-codec/default.nix

diff --git a/pkgs/development/python-modules/openapi-codec/default.nix b/pkgs/development/python-modules/openapi-codec/default.nix
new file mode 100644
index 000000000000..7e154ac3c36a
--- /dev/null
+++ b/pkgs/development/python-modules/openapi-codec/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+, coverage
+, pytestCheckHook
+, flake8
+# runtime
+, coreapi
+}:
+
+buildPythonPackage rec {
+  pname = "openapi-codec";
+  version = "1.3.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "core-api";
+    repo = "python-openapi-codec";
+    rev = version;
+    hash = "sha256-2pRt/AuNofj2k9FaO5JNBt4fFZwtZyvgalyPp0u70EY=";
+  };
+
+  propagatedBuildInputs = [
+    coreapi
+  ];
+
+  nativeCheckInputs = [
+    coverage
+    pytestCheckHook
+    flake8
+  ];
+
+  pythonImportsCheck = [ "openapi_codec" ];
+
+  checkPhase = ''
+    python runtests
+  '';
+
+  meta = with lib; {
+    description = "An OpenAPI codec for Core API";
+    homepage = "https://github.com/Core-api/python-openapi-codec";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ s1341 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6585c109103..ba9dda97ce0d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7418,6 +7418,8 @@ self: super: with self; {
 
   openaiauth = callPackage ../development/python-modules/openaiauth { };
 
+  openapi-codec = callPackage ../development/python-modules/openapi-codec { };
+
   openapi-core = callPackage ../development/python-modules/openapi-core { };
 
   overly = callPackage ../development/python-modules/overly { };
