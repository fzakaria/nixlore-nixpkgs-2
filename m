From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] codequestion: init at 2.0.0
Date: Mon, 10 Oct 2022 19:43:33 +0000
Message-ID: <195402.patch.fe3691fcccbb@nixpkgs.nixlore.dev>
In-Reply-To: <195402@nixpkgs.nixlore.dev>
References: <195402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195402/commits/fe3691fcccbb5064c3f5e87388dda8f2ae2e4265
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/codequestion/default.nix            | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/tools/codequestion/default.nix

diff --git a/pkgs/development/tools/codequestion/default.nix b/pkgs/development/tools/codequestion/default.nix
new file mode 100644
index 000000000000..6cd8a4fd863a
--- /dev/null
+++ b/pkgs/development/tools/codequestion/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+let
+  inherit (python3.pkgs) buildPythonApplication pytestCheckHook;
+in
+
+buildPythonApplication rec {
+  pname = "codequestion";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "neuml";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-QkkSLtVxkPZHyuVaXhrf9zZIqV8sXb8TFUKCH8bJ82A=";
+  };
+
+  propagatedBuildInputs = [ ];
+
+
+  checkInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    homepage = "https://github.com/neuml/codequestion";
+    description = "Semantic search for developers ";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ehllie ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3cdbf696c65..3c30a99b926e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23079,6 +23079,8 @@ with pkgs;
 
   codeowners = callPackage ../development/tools/codeowners { };
 
+  codequestion = callPackage ../development/tools/codequestion { };
+
   couchdb3 = callPackage ../servers/http/couchdb/3.nix {
     erlang = buildPackages.erlangR22;
   };
