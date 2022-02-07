From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailman-rss: move expression
Date: Mon, 07 Feb 2022 01:55:42 +0000
Message-ID: <158425.patch.64486c955361@nixpkgs.nixlore.dev>
In-Reply-To: <158425@nixpkgs.nixlore.dev>
References: <158425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158425/commits/64486c9553616c73f5c52fddf50f743ca4720ab4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mailman-rss/default.nix    | 25 -------------------
 pkgs/tools/misc/mailman-rss/default.nix       | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 26 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mailman-rss/default.nix
 create mode 100644 pkgs/tools/misc/mailman-rss/default.nix

diff --git a/pkgs/development/python-modules/mailman-rss/default.nix b/pkgs/development/python-modules/mailman-rss/default.nix
deleted file mode 100644
index f71b62c67fc4..000000000000
--- a/pkgs/development/python-modules/mailman-rss/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, python3Packages, withTwitter ? false}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "mailman-rss";
-  version = "0.2.4";
-
-  src = python3Packages.fetchPypi {
-    inherit pname version;
-    sha256 = "1brrik70jyagxa9l0cfmlxvqpilwj1q655bphxnvjxyganxf4c00";
-  };
-
-  propagatedBuildInputs = with python3Packages; [ python-dateutil future requests beautifulsoup4 ]
-    ++ lib.optional withTwitter python3Packages.twitter
-  ;
-
-  # No tests in Pypi Tarball
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Mailman archive -> rss converter";
-    homepage = "https://github.com/kyamagu/mailman-rss";
-    license = licenses.mit;
-    maintainers = with maintainers; [ samueldr ];
-  };
-}
diff --git a/pkgs/tools/misc/mailman-rss/default.nix b/pkgs/tools/misc/mailman-rss/default.nix
new file mode 100644
index 000000000000..f71b62c67fc4
--- /dev/null
+++ b/pkgs/tools/misc/mailman-rss/default.nix
@@ -0,0 +1,25 @@
+{ lib, python3Packages, withTwitter ? false}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "mailman-rss";
+  version = "0.2.4";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "1brrik70jyagxa9l0cfmlxvqpilwj1q655bphxnvjxyganxf4c00";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ python-dateutil future requests beautifulsoup4 ]
+    ++ lib.optional withTwitter python3Packages.twitter
+  ;
+
+  # No tests in Pypi Tarball
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Mailman archive -> rss converter";
+    homepage = "https://github.com/kyamagu/mailman-rss";
+    license = licenses.mit;
+    maintainers = with maintainers; [ samueldr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e1788cb1e57..8dca2710a6d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21390,7 +21390,7 @@ with pkgs;
 
   mailman = callPackage ../servers/mail/mailman/wrapped.nix { };
 
-  mailman-rss = callPackage ../development/python-modules/mailman-rss { };
+  mailman-rss = callPackage ../tools/misc/mailman-rss { };
 
   mailman-web = with python3.pkgs; toPythonApplication mailman-web;
 
