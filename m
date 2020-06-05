From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.jsonrpcclient: init at 3.3.6
Date: Fri, 05 Jun 2020 16:15:04 +0000
Message-ID: <89549.patch.b9bd34816a1e@nixpkgs.nixlore.dev>
In-Reply-To: <89549@nixpkgs.nixlore.dev>
References: <89549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89549/commits/b9bd34816a1e496644972fbd61adb70ad0ce8b7a
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsonrpcclient/default.nix  | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/jsonrpcclient/default.nix

diff --git a/pkgs/development/python-modules/jsonrpcclient/default.nix b/pkgs/development/python-modules/jsonrpcclient/default.nix
new file mode 100644
index 000000000000..66dd8b2cd9f7
--- /dev/null
+++ b/pkgs/development/python-modules/jsonrpcclient/default.nix
@@ -0,0 +1,42 @@
+{ stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, apply_defaults
+, click
+, jsonschema
+, mock
+, pytest
+, pytest-asyncio
+, aiohttp
+, requests
+, responses
+, pyzmq
+, testfixtures
+, tornado
+, websockets
+}:
+
+buildPythonPackage rec {
+  pname = "jsonrpcclient";
+  version = "3.3.6";
+
+  src = fetchFromGitHub {
+    owner = "bcb";
+    repo = pname;
+    rev = version;
+    sha256 = "1cy0y8pwi1dvz1hgbsnys2ck0v5rxmfkgn9qajd8h62cwv2wwjja";
+  };
+
+  propagatedBuildInputs = [ apply_defaults click jsonschema ];
+
+  checkInputs = [ mock pytest pytest-asyncio aiohttp requests responses pyzmq testfixtures tornado websockets ];
+  checkPhase = "pytest";
+
+  meta = with stdenv.lib; {
+    description = "Send JSON-RPC requests";
+    homepage = "https://github.com/bcb/jsonrpcclient";
+    license = licenses.mit;
+    maintainers = with maintainers; [ prusnak ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99fe4078451b..4c540e368be5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -865,6 +865,8 @@ in {
 
   jsonpath = callPackage ../development/python-modules/jsonpath { };
 
+  jsonrpcclient = callPackage ../development/python-modules/jsonrpcclient { };
+
   junit-xml = callPackage ../development/python-modules/junit-xml { };
 
   junitparser = callPackage ../development/python-modules/junitparser { };
