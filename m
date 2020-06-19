From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] visdom: init at 0.1.8.9
Date: Fri, 19 Jun 2020 07:41:55 +0000
Message-ID: <91083.patch.bd4d95249a03@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/bd4d95249a03b67461d620abfebcd12e18599347
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/visdom/default.nix | 28 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/misc/visdom/default.nix

diff --git a/pkgs/applications/misc/visdom/default.nix b/pkgs/applications/misc/visdom/default.nix
new file mode 100644
index 000000000000..d0e161e97117
--- /dev/null
+++ b/pkgs/applications/misc/visdom/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "visdom";
+  version = "0.1.8.9";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "09kiczx2i5asqsv214fz7sx8wlyldgbqvxwrd0alhjn24cvx4fn7";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    jsonpatch
+    pillow
+    pyzmq
+    requests
+    scipy
+    torchfile
+    tornado
+    websocket_client
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/facebookresearch/visdom";
+    description = "A tool for visualizing live, rich data for Torch and Numpy";
+    license = licenses.cc-by-nc-40;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b75e8117abb6..085177a3fc32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3171,6 +3171,8 @@ in
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  visdom = callPackage ../applications/misc/visdom { };
+
   volctl = callPackage ../tools/audio/volctl { };
 
   vorta = python3Packages.callPackage ../applications/backup/vorta { };
