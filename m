From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python2Packages.ruamel-yaml-clib: reinit at 2.0.0
Date: Mon, 22 Nov 2021 22:03:57 +0000
Message-ID: <147055.patch.d2ad52731351@nixpkgs.nixlore.dev>
In-Reply-To: <147055@nixpkgs.nixlore.dev>
References: <147055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147055/commits/d2ad52731351dd1deb9a16fb75bde7ec243a55bd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ruamel-yaml-clib/2.0.nix   | 26 +++++++++++++++++++
 pkgs/top-level/python2-packages.nix           |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/ruamel-yaml-clib/2.0.nix

diff --git a/pkgs/development/python-modules/ruamel-yaml-clib/2.0.nix b/pkgs/development/python-modules/ruamel-yaml-clib/2.0.nix
new file mode 100644
index 000000000000..59e06ee82093
--- /dev/null
+++ b/pkgs/development/python-modules/ruamel-yaml-clib/2.0.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildPythonPackage
+, fetchhg
+, ruamel-base
+, ruamel-ordereddict ? null
+}:
+
+buildPythonPackage rec {
+  pname = "ruamel-yaml-clib";
+  version = "0.2.0";
+
+  src = fetchhg {
+    url = "http://hg.code.sf.net/p/ruamel-yaml-clib/code";
+    rev = version;
+    sha256 = "0kq6zi96qlm72lzj90fc2rfk6nm5kqhk6qxdl8wl9s3a42b0v6wl";
+  };
+
+  # outputs match wheel
+  doCheck = false;
+
+  meta = with lib; {
+    description = "YAML parser/emitter that supports roundtrip preservation of comments, seq/map flow style, and map key order";
+    homepage = "https://sourceforge.net/projects/ruamel-yaml-clib/";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index b84c8fd1a9cb..2a4be77a4323 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -545,6 +545,8 @@ with self; with super; {
 
   ruamel-yaml = callPackage ../development/python-modules/ruamel-yaml/0.16.nix { };
 
+  ruamel-yaml-clib = callPackage ../development/python-modules/ruamel-yaml-clib/2.0.nix { };
+
   runsnakerun = callPackage ../development/python-modules/runsnakerun { };
 
   rpm = disabled super.rpm;
