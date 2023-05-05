From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.openapi-schema-pydantic: init at 1.2.4
Date: Fri, 05 May 2023 07:31:45 +0000
Message-ID: <230056.patch.54c58fda51aa@nixpkgs.nixlore.dev>
In-Reply-To: <230056@nixpkgs.nixlore.dev>
References: <230056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230056/commits/54c58fda51aac7aaf233dea41b59c77c555e16a3
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openapi-schema-pydantic/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/openapi-schema-pydantic/default.nix

diff --git a/pkgs/development/python-modules/openapi-schema-pydantic/default.nix b/pkgs/development/python-modules/openapi-schema-pydantic/default.nix
new file mode 100644
index 000000000000..1930dc237f05
--- /dev/null
+++ b/pkgs/development/python-modules/openapi-schema-pydantic/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, pydantic
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "openapi-schema-pydantic";
+  version = "1.2.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-PiLPWLdKafdSzH5fFTf25EFkKC2ycAy7zTu5nd0GUZY=";
+  };
+
+  propagatedBuildInputs = [
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # these tests are broken with `pydantic >= 1.10`
+    # but this library seems to work fine.
+    # e.g. https://github.com/hwchase17/langchain/blob/d86ed15d8884d5a3f120a433b9dda065647e4534/poetry.lock#L6011-L6012
+    "test_pydantic_discriminator_schema_generation"
+    "test_pydantic_discriminator_openapi_generation"
+  ];
+
+  meta = with lib; {
+    description = "OpenAPI (v3) specification schema as pydantic class";
+    homepage = "https://github.com/kuimono/openapi-schema-pydantic";
+    changelog = "https://github.com/kuimono/openapi-schema-pydantic/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73b8679c0561..93913fecde01 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6910,6 +6910,8 @@ self: super: with self; {
 
   openant = callPackage ../development/python-modules/openant { };
 
+  openapi-schema-pydantic = callPackage ../development/python-modules/openapi-schema-pydantic { };
+
   openapi-schema-validator = callPackage ../development/python-modules/openapi-schema-validator { };
 
   openapi-spec-validator = callPackage ../development/python-modules/openapi-spec-validator { };
