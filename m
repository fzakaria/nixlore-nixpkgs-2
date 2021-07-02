From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] httpagentparser: init at 1.9.1
Date: Fri, 02 Jul 2021 12:24:55 +0000
Message-ID: <128986.patch.ecfae0fb448c@nixpkgs.nixlore.dev>
In-Reply-To: <128986@nixpkgs.nixlore.dev>
References: <128986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128986/commits/ecfae0fb448c0456c1a0acebd0aa4d492ac8683c
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../httpagentparser/default.nix               | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/httpagentparser/default.nix

diff --git a/pkgs/development/python-modules/httpagentparser/default.nix b/pkgs/development/python-modules/httpagentparser/default.nix
new file mode 100644
index 000000000000..28acbd250aad
--- /dev/null
+++ b/pkgs/development/python-modules/httpagentparser/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonAtLeast
+, tox
+}:
+
+buildPythonPackage rec {
+  pname = "httpagentparser";
+  version = "1.9.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "73Y9MZk912GCWs7myLNL4yuVzxZ10cc8PNNfnlKDGyY=";
+  };
+
+  checkInputs = [
+    tox
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://pypi.org/project/httpagentparser/";
+    description = "Extracts OS Browser etc information from http user agent string";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ mkg20001 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d89024fa363..fe2bdc2ac207 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3328,6 +3328,8 @@ in {
 
   httpauth = callPackage ../development/python-modules/httpauth { };
 
+  httpagentparser = callPackage ../development/python-modules/httpagentparser { };
+
   httpbin = callPackage ../development/python-modules/httpbin { };
 
   httpcore = callPackage ../development/python-modules/httpcore { };
