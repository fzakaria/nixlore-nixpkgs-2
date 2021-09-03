From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] add daemons
Date: Fri, 03 Sep 2021 02:12:39 +0000
Message-ID: <136540.patch.86c0e2d543c3@nixpkgs.nixlore.dev>
In-Reply-To: <136540@nixpkgs.nixlore.dev>
References: <136540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136540/commits/86c0e2d543c3420aa3ccd0a0db4cff55e769e009
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/daemons/default.nix        | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/daemons/default.nix

diff --git a/pkgs/development/python-modules/daemons/default.nix b/pkgs/development/python-modules/daemons/default.nix
new file mode 100644
index 000000000000..626f02c680b8
--- /dev/null
+++ b/pkgs/development/python-modules/daemons/default.nix
@@ -0,0 +1,23 @@
+{ lib, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "daemons";
+  version = "1.3.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0cvyhrna1djpcjp957f46lpzgzxxpp4mhm12xhg8q3cf9pcv3nip";
+  };
+
+  # no tests available
+  #doCheck = false;
+  #pythonImportsCheck = [ "pychromecast" ];
+
+  meta = with lib; {
+    description = "Well behaved unix daemons for every occasion.";
+    homepage    = "https://github.com/kevinconway/daemons";
+    license     = licenses.asl20;
+    maintainers = with maintainers; [ tomfitzhenry ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4ab6789c45e..1dff805c2981 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1792,6 +1792,8 @@ in {
 
   dacite = callPackage ../development/python-modules/dacite { };
 
+  daemons = callPackage ../development/python-modules/daemons { };
+
   daemonize = callPackage ../development/python-modules/daemonize { };
 
   daemonocle = callPackage ../development/python-modules/daemonocle { };
