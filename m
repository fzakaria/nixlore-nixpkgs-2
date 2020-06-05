From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.jsonrpcserver: init at 4.1.3
Date: Fri, 05 Jun 2020 16:15:05 +0000
Message-ID: <89549.patch.a597a8a51532@nixpkgs.nixlore.dev>
In-Reply-To: <89549@nixpkgs.nixlore.dev>
References: <89549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89549/commits/a597a8a5153227956e711be3454f5dfcf2b46b59
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsonrpcserver/default.nix  | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/jsonrpcserver/default.nix

diff --git a/pkgs/development/python-modules/jsonrpcserver/default.nix b/pkgs/development/python-modules/jsonrpcserver/default.nix
new file mode 100644
index 000000000000..00eb6dbb6f2e
--- /dev/null
+++ b/pkgs/development/python-modules/jsonrpcserver/default.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, apply_defaults
+, jsonschema
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "jsonrpcserver";
+  version = "4.1.3";
+
+  src = fetchFromGitHub {
+    owner = "bcb";
+    repo = pname;
+    rev = version;
+    sha256 = "0s1v0q2wrfrds5gj7myy3sk5x7xhjlghc8dia2a8ncb9a6cyx84v";
+  };
+
+  propagatedBuildInputs = [ apply_defaults jsonschema ];
+
+  checkInputs = [ pytest ];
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
index 4c540e368be5..2a18c0e8798e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -867,6 +867,8 @@ in {
 
   jsonrpcclient = callPackage ../development/python-modules/jsonrpcclient { };
 
+  jsonrpcserver = callPackage ../development/python-modules/jsonrpcserver { };
+
   junit-xml = callPackage ../development/python-modules/junit-xml { };
 
   junitparser = callPackage ../development/python-modules/junitparser { };
