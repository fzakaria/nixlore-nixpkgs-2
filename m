From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] add caio
Date: Fri, 03 Sep 2021 02:12:38 +0000
Message-ID: <136540.patch.91e6f026ecfc@nixpkgs.nixlore.dev>
In-Reply-To: <136540@nixpkgs.nixlore.dev>
References: <136540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136540/commits/91e6f026ecfc52cdb2384759373f73d18d4a8fac
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/caio/default.nix           | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/caio/default.nix

diff --git a/pkgs/development/python-modules/caio/default.nix b/pkgs/development/python-modules/caio/default.nix
new file mode 100644
index 000000000000..ac6c31cb7485
--- /dev/null
+++ b/pkgs/development/python-modules/caio/default.nix
@@ -0,0 +1,23 @@
+{ lib, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "caio";
+  version = "0.9.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0h3a7agljnkrg4aaia3rwz58mxgzl5mcdb68r75avfmq130b0iif";
+  };
+
+  # no tests available
+  #doCheck = false;
+  #pythonImportsCheck = [ "" ];
+
+  meta = with lib; {
+    description = "Asynchronous file IO for Linux POSIX and Windows.";
+    homepage    = "https://github.com/mosquito/caio";
+    license     = licenses.asl20;
+    maintainers = with maintainers; [ tomfitzhenry ];
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de99651cca6a..c4ab6789c45e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1303,6 +1303,8 @@ in {
     inherit (self) python numpy boost;
   });
 
+  caio = callPackage ../development/python-modules/caio { };
+
   cairocffi = callPackage ../development/python-modules/cairocffi { };
 
   cairosvg = callPackage ../development/python-modules/cairosvg { };
